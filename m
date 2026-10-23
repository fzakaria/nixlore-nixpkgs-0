From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradient: 2.0.0 -> 2.0.1, gradient-cli: 2.0.0 -> 2.0.1
Date: Fri, 23 Oct 2026 13:36:55 +0000
Message-ID: <576763.c6366174564@nixpkgs.nixlore.dev>
In-Reply-To: <576763@nixpkgs.nixlore.dev>
References: <576763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576763#issuecomment-6366174564
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[8](https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/39853992060/job/120088986761#step:6:15250)
  gradient>   stdout ---
  gradient> 
  gradient>     running 1 test
  gradient>     test database::tests::a_database_without_finish_fails_its_test - should panic ... FAILED
  gradient> 
  gradient>     failures:
  gradient> 
  gradient>     ---- database::tests::a_database_without_finish_fails_its_test stdout ----
  gradient>     note: panic did not contain expected string
  gradient>           panic message: "tests need a Postgres 18 behind PGHOST, PGUSER and PGDATABASE: PoolTimedOut"
  gradient>      expected substring: "finish() did not run"
  gradient> 
  gradient>     failures:
  gradient>         database::tests::a_database_without_finish_fails_its_test
  gradient> 
  gradient>     test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 26 filtered out; finished in 5.00s
  gradient>     
  gradient>   stderr ---
  gradient> 
  gradient>     thread 'database::tests::a_database_without_finish_fails_its_test' (74071) panicked at gradient-fixtures/src/database.rs:341:10:
  gradient>     tests need a Postgres 18 behind PGHOST, PGUSER and PGDATABASE: PoolTimedOut
  gradient>     note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
  gradient> 
  gradient>   Cancelling due to test failure: 3 tests still running
  gradient>         FAIL [   5.008s] gradient-fixtures database::tests::a_failing_test_keeps_its_database_without_a_second_panic
  gradient>   stdout ---
  gradient> 
  gradient>     running 1 test
  gradient>     test database::tests::a_failing_test_keeps_its_database_without_a_second_panic - should panic ... FAILED
  gradient> 
  gradient>     failures:
  gradient> 
  gradient>     ---- database::tests::a_failing_test_keeps_its_database_without_a_second_panic stdout ----
  gradient>     note: panic did not contain expected string
  gradient>           panic message: "tests need a Postgres 18 behind PGHOST, PGUSER and PGDATABASE: PoolTimedOut"
  gradient>      expected substring: "the test itself failed"
  gradient> 
  gradient>     failures:
  gradient>         database::tests::a_failing_test_keeps_its_database_without_a_second_panic
  gradient> 
  gradient>     test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 26 filtered out; finished in 5.00s
  gradient>     
  gradient>   stderr ---
  gradient> 
  gradient>     thread 'database::tests::a_failing_test_keeps_its_database_without_a_second_panic' (74073) panicked at gradient-fixtures/src/database.rs:341:10:
  gradient>     tests need a Postgres 18 behind PGHOST, PGUSER and PGDATABASE: PoolTimedOut
  gradient>     note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
  gradient> 
  gradient>         FAIL [   5.007s] gradient-fixtures database::tests::a_finished_database_is_gone
  gradient>   stdout ---
  gradient> 
  gradient>     running 1 test
  gradient>     test database::tests::a_finished_database_is_gone ... FAILED
  gradient> 
  gradient>     failures:
  gradient> 
  gradient>     failures:
  gradient>         database::tests::a_finished_database_is_gone
  gradient> 
  gradient>     test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 26 filtered out; finished in 5.00s
  gradient>     
  gradient>   stderr ---
  gradient> 
  gradient>     thread 'database::tests::a_finished_database_is_gone' (74076) panicked at gradient-fixtures/src/database.rs:341:10:
  gradient>     tests need a Postgres 18 behind PGHOST, PGUSER and PGDATABASE: PoolTimedOut
  gradient>     note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
  gradient> 
  gradient>         FAIL [   5.006s] gradient-fixtures database::tests::a_test_database_starts_from_the_migrated_template
  gradient>   stdout ---
  gradient> 
  gradient>     running 1 test
  gradient>     test database::tests::a_test_database_starts_from_the_migrated_template ... FAILED
  gradient> 
  gradient>     failures:
  gradient> 
  gradient>     failures:
  gradient>         database::tests::a_test_database_starts_from_the_migrated_template
  gradient> 
  gradient>     test result: FAILED. 0 passed; 1 failed; 0 ignored; 0 measured; 26 filtered out; finished in 5.00s
  gradient>     
  gradient>   stderr ---
  gradient> 
  gradient>     thread 'database::tests::a_test_database_starts_from_the_migrated_template' (74081) panicked at gradient-fixtures/src/database.rs:341:10:
  gradient>     tests need a Postgres 18 behind PGHOST, PGUSER and PGDATABASE: PoolTimedOut
  gradient>     note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
  gradient> 
  gradient> ------------
  gradient>      Summary [   7.583s] 810/3387 tests run: 806 passed, 4 failed, 20 skipped
  gradient>         FAIL [   5.008s] gradient-fixtures database::tests::a_database_without_finish_fails_its_test
  gradient>         FAIL [   5.008s] gradient-fixtures database::tests::a_failing_test_keeps_its_database_without_a_second_panic
  gradient>         FAIL [   5.007s] gradient-fixtures database::tests::a_finished_database_is_gone
  gradient>         FAIL [   5.006s] gradient-fixtures database::tests::a_test_database_starts_from_the_migrated_template
  gradient> warning: 2577/3387 tests were not run due to test failure (run with --no-fail-fast to run all tests, or run with --max-fail)
  gradient> error: test run failed
  error: Cannot build '/nix/store/ps01yyrwscfjiamym70di2rrm5jyhk1b-gradient-2.0.1.drv'.
```
