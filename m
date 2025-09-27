From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deno: remove esbuild use in tests, keep denort in a separate output
Date: Sat, 27 Sep 2025 11:21:09 +0000
Message-ID: <445232.c3341540797@nixpkgs.nixlore.dev>
In-Reply-To: <445232@nixpkgs.nixlore.dev>
References: <445232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445232#issuecomment-3341540797
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 445232`
Commit: `d2ea5465fc0af11aa8bbc358d03333716dea32f4`

---
### `aarch64-darwin`

  :x: 9 packages failed to build:

- deno
- deno.rt
- era
- gleam
- quarto
- quartoMinimal
- rstudio
- rstudioWrapper
- silverbullet

---

Error logs: `aarch64-darwin`

deno
<pre>[bundle_test 000.78]
[bundle_test 000.78]
[bundle_test 000.78] thread &#x27;&lt;unnamed&gt;&#x27; panicked at cli/tools/bundle/mod.rs:560:8:
[bundle_test 000.78] called `Result::unwrap()` on an `Err` value: channel closed
[bundle_test 000.78] note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
[bundle_test 000.78] bundle: basic in-memory bundle succeeds and returns content ...

thread &#x27;js_unit_tests::bundle_test&#x27; panicked at tests/integration/js_unit_tests.rs:246:3:
assertion `left == right` failed: Deno should have exited cleanly
  left: Some(0)
 right: Some(1)
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

failures:
    js_unit_tests::bundle_test

test result: FAILED. 795 passed; 1 failed; 12 ignored; 0 measured; 60 filtered out; finished in 90.35s

error: test failed, to rerun pass `-p cli_tests --test integration_tests`</pre>
