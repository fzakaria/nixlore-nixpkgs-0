From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gittype: init at 0.10.0
Date: Mon, 08 Dec 2025 07:28:33 +0000
Message-ID: <468893.c3625380148@nixpkgs.nixlore.dev>
In-Reply-To: <468893@nixpkgs.nixlore.dev>
References: <468893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468893#issuecomment-3625380148
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#468893](https://github.com/NixOS/nixpkgs/pull/468893)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468893`
Commit: [`f07ad4d1fdf0eed8e976e44ca7d4aa467695611f`](https://github.com/NixOS/nixpkgs/commit/f07ad4d1fdf0eed8e976e44ca7d4aa467695611f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f07ad4d1fdf0eed8e976e44ca7d4aa467695611f..pull/468893/head))
Merge: [`ac426de0dc1157246d98e0b8aad12a9b2b969a38`](https://github.com/NixOS/nixpkgs/commit/ac426de0dc1157246d98e0b8aad12a9b2b969a38)

Logs: https://github.com/chillcicada/nixpkgs-review-gha/actions/runs/20019669209

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gittype

---
### `aarch64-linux`

  :x: 1 package failed to build:

- gittype

---

Error logs: `aarch64-linux`

gittype
<pre>test integration::languages::dart::typing_core::dart_function_with_comment ... ok
test integration::languages::dart::extractor::test_dart_variable_extraction ... ok
test integration::languages::dart::typing_core::dart_widget_with_comments ... ok
test integration::languages::go::extractor::test_go_const_var_type_alias_extraction ... ok
test integration::languages::go::extractor::test_go_function_extraction ... ok
test integration::languages::go::typing_core::go_function_with_block_comment ... ok
test integration::languages::go::extractor::test_go_interface_extraction ... ok
test integration::languages::go::typing_core::go_function_with_comment ... ok
test integration::languages::go::typing_core::go_goroutine_with_comments ... ok
test integration::languages::go::typing_core::go_interface_with_comments ... ok
test integration::languages::go::extractor::test_go_complex_algorithm_extraction ... ok
test integration::languages::go::typing_core::go_struct_with_comments ... ok
test integration::languages::go::extractor::test_go_struct_extraction ... ok
test integration::languages::haskell::extractor::test_haskell_data_type_extraction ... ok
malloc(): mismatching next-&gt;prev_size (unsorted)
test integration::languages::haskell::extractor::test_haskell_comprehensive_extraction ... ok
error: test failed, to rerun pass `--test mod`

Caused by:
  process didn&#x27;t exit successfully: `/build/source/target/aarch64-unknown-linux-gnu/release/deps/mod-2663ac7668e8e0cc` (signal: 6, SIGABRT: process abort signal)</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- gittype

---

Error logs: `x86_64-darwin`

gittype
<pre>
---- unit::scoring::calculator::stage::test_calculate_with_pauses stdout ----

thread &#x27;unit::scoring::calculator::stage::test_calculate_with_pauses&#x27; (96335) panicked at tests/unit/scoring/calculator/stage.rs:132:5:
assertion failed: (result.completion_time.as_millis() as i64 - 100).abs() &lt; 20
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- unit::scoring::tracker::stage::test_pause_resume stdout ----

thread &#x27;unit::scoring::tracker::stage::test_pause_resume&#x27; (96365) panicked at tests/unit/scoring/tracker/stage.rs:98:5:
assertion failed: (data.elapsed_time.as_millis() as i64 - 100).abs() &lt; 20

failures:
    unit::scoring::calculator::stage::test_calculate_with_pauses
    unit::scoring::tracker::stage::test_pause_resume

test result: FAILED. 574 passed; 2 failed; 4 ignored; 0 measured; 0 filtered out; finished in 7.60s

error: test failed, to rerun pass `--test mod`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- gittype

---

Error logs: `aarch64-darwin`

gittype
<pre>test unit::version::checker_test::test_is_version_newer ... ok
test unit::version::checker_test::test_parse_version ... ok
test unit::scoring::tracker::stage::test_pause_resume ... ok
test unit::scoring::calculator::stage::test_calculate_basic_correct ... ok

failures:

---- unit::scoring::calculator::stage::test_calculate_with_pauses stdout ----

thread &#x27;unit::scoring::calculator::stage::test_calculate_with_pauses&#x27; (72151) panicked at tests/unit/scoring/calculator/stage.rs:132:5:
assertion failed: (result.completion_time.as_millis() as i64 - 100).abs() &lt; 20
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    unit::scoring::calculator::stage::test_calculate_with_pauses

test result: FAILED. 575 passed; 1 failed; 4 ignored; 0 measured; 0 filtered out; finished in 6.94s

error: test failed, to rerun pass `--test mod`</pre>
