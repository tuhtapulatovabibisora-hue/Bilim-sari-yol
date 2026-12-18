create table if not exists public.test_results (
  id uuid primary key default gen_random_uuid(),
  student_name text not null,
  subject text not null,
  test_type text not null,
  topic_id text,
  score integer not null check (score >= 0),
  total integer not null check (total > 0),
  percentage integer not null check (percentage >= 0 and percentage <= 100),
  level integer not null check (level >= 1 and level <= 5),
  answers jsonb not null default '[]'::jsonb,
  created_at timestamptz not null default now()
);

alter table public.test_results enable row level security;

grant usage on schema public to anon, authenticated;
grant insert on table public.test_results to anon, authenticated;
grant select on table public.test_results to authenticated;

drop policy if exists "Anyone can submit test results" on public.test_results;
create policy "Anyone can submit test results"
on public.test_results
for insert
to anon, authenticated
with check (true);

drop policy if exists "Only admin can view test results" on public.test_results;
create policy "Only admin can view test results"
on public.test_results
for select
to authenticated
using ((auth.jwt() ->> 'email') = 'testfanlar2@gmail.com');
