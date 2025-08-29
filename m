From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.4.4 -> 2.4.5
Date: Fri, 29 Aug 2025 20:35:16 +0000
Message-ID: <438315.c3238208720@nixpkgs.nixlore.dev>
In-Reply-To: <438315@nixpkgs.nixlore.dev>
References: <438315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438315#issuecomment-3238208720
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 438315`

Logs: https://github.com/MisileLab/nixpkgs-review-gha/actions/runs/17330637346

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
### `x86_64-darwin` (sandbox = true)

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
<pre>Could not find regex in text:
error: Uncaught (in promise) PermissionDenied: Operation not permitted (os error 1)

---- serve::deno_run_serve_with_unix_socket_from_env stdout ----
command /nix/build/nix-build-deno-2.4.5.drv-3978-3828419095/source/target/x86_64-apple-darwin/release/deno run --allow-read=/nix/build/nix-build-deno-2.4.5.drv-3978-3828419095/.tmp65EkHe/listen.sock --allow-write=/nix/build/nix-build-deno-2.4.5.drv-3978-3828419095/.tmp65EkHe/listen.sock ./serve/run_serve.ts
command cwd /nix/build/nix-build-deno-2.4.5.drv-3978-3828419095/source/tests/testdata

thread 'serve::deno_run_serve_with_unix_socket_from_env' panicked at tests/integration/serve_tests.rs:334:6:
called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }

failures:
    js_unit_tests::http_test
    js_unit_tests::remove_test
    serve::deno_run_serve_with_duplicate_env_addr
    serve::deno_run_serve_with_unix_socket_from_env

test result: FAILED. 775 passed; 4 failed; 12 ignored; 0 measured; 53 filtered out; finished in 1136.12s

error: test failed, to rerun pass `-p cli_tests --test integration_tests`</pre>

---
### `aarch64-darwin` (sandbox = true)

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
command /nix/build/nix-build-deno-2.4.5.drv-3313-2383265510/source/target/aarch64-apple-darwin/release/deno run --allow-read=/nix/build/nix-build-deno-2.4.5.drv-3313-2383265510/.tmpM5LDZC/listen.sock --allow-write=/nix/build/nix-build-deno-2.4.5.drv-3313-2383265510/.tmpM5LDZC/listen.sock ./serve/run_serve.ts
command cwd /nix/build/nix-build-deno-2.4.5.drv-3313-2383265510/source/tests/testdata

thread 'serve::deno_run_serve_with_unix_socket_from_env' panicked at tests/integration/serve_tests.rs:334:6:
called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: "No such file or directory" }

failures:
    js_unit_tests::http_test
    js_unit_tests::remove_test
    serve::deno_run_serve_with_duplicate_env_addr
    serve::deno_run_serve_with_unix_socket_from_env

test result: FAILED. 775 passed; 4 failed; 12 ignored; 0 measured; 53 filtered out; finished in 376.19s

error: test failed, to rerun pass `-p cli_tests --test integration_tests`</pre>
