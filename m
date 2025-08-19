From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.4.3 -> 2.4.4
Date: Tue, 19 Aug 2025 16:45:15 +0000
Message-ID: <433579.c3201473734@nixpkgs.nixlore.dev>
In-Reply-To: <433579@nixpkgs.nixlore.dev>
References: <433579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433579#issuecomment-3201473734
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433579`

Logs: https://github.com/06kellyjac/nixpkgs-review-gha/actions/runs/17071705133

---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- deno
- era
- gleam
- quarto
- quartoMinimal
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- silverbullet
- windmill

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- deno
- era
- gleam
- quarto
- quartoMinimal
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- silverbullet
- windmill

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- deno
- era
- gleam
- quarto
- quartoMinimal
- rstudio
- rstudioWrapper
- silverbullet

---

Error logs: `x86_64-darwin`

deno
<pre>
---- serve::deno_run_serve_with_unix_socket_from_env stdout ----
command /nix/build/nix-build-deno-2.4.4.drv-5886-2324023650/source/target/x86_64-apple-darwin/release/deno run --allow-read=/nix/build/nix-build-deno-2.4.4.drv-5886-2324023650/.tmpBmCwVC/listen.sock --allow-write=/nix/build/nix-build-deno-2.4.4.drv-5886-2324023650/.tmpBmCwVC/listen.sock ./serve/run_serve.ts
command cwd /nix/build/nix-build-deno-2.4.4.drv-5886-2324023650/source/tests/testdata

thread 'serve::deno_run_serve_with_unix_socket_from_env' panicked at tests/integration/serve_tests.rs:334:6:
called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }

failures:
    inspector::inspector_profile
    js_unit_tests::http_test
    js_unit_tests::remove_test
    js_unit_tests::tls_test
    serve::deno_run_serve_with_duplicate_env_addr
    serve::deno_run_serve_with_unix_socket_from_env

test result: FAILED. 771 passed; 6 failed; 12 ignored; 0 measured; 53 filtered out; finished in 785.31s

error: test failed, to rerun pass `-p cli_tests --test integration_tests`</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- deno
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
<pre>Could not find regex in text:
error: Uncaught (in promise) PermissionDenied: Operation not permitted (os error 1)

---- serve::deno_run_serve_with_unix_socket_from_env stdout ----
command /nix/build/nix-build-deno-2.4.4.drv-4478-1009573437/source/target/aarch64-apple-darwin/release/deno run --allow-read=/nix/build/nix-build-deno-2.4.4.drv-4478-1009573437/.tmpgeSmdM/listen.sock --allow-write=/nix/build/nix-build-deno-2.4.4.drv-4478-1009573437/.tmpgeSmdM/listen.sock ./serve/run_serve.ts
command cwd /nix/build/nix-build-deno-2.4.4.drv-4478-1009573437/source/tests/testdata

thread 'serve::deno_run_serve_with_unix_socket_from_env' panicked at tests/integration/serve_tests.rs:334:6:
called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }

failures:
    js_unit_tests::http_test
    js_unit_tests::remove_test
    serve::deno_run_serve_with_duplicate_env_addr
    serve::deno_run_serve_with_unix_socket_from_env

test result: FAILED. 773 passed; 4 failed; 12 ignored; 0 measured; 53 filtered out; finished in 303.30s

error: test failed, to rerun pass `-p cli_tests --test integration_tests`</pre>
