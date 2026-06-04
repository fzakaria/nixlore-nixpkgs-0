From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openlogi: init at 0.4.1
Date: Thu, 04 Jun 2026 06:48:03 +0000
Message-ID: <527640.c4619711684@nixpkgs.nixlore.dev>
In-Reply-To: <527640@nixpkgs.nixlore.dev>
References: <527640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527640#issuecomment-4619711684
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 527640`
Commit: [`09f6e7c8aa7e380dac7ce0be060aff7a6eab07f0`](https://github.com/NixOS/nixpkgs/commit/09f6e7c8aa7e380dac7ce0be060aff7a6eab07f0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/09f6e7c8aa7e380dac7ce0be060aff7a6eab07f0..pull/527640/head))
Merge: [`fca6d11572c2022246a72ad8f6317f7e0f3a1615`](https://github.com/NixOS/nixpkgs/commit/fca6d11572c2022246a72ad8f6317f7e0f3a1615)

Logs: https://github.com/tomasriveral/nixpkgs-review-gha/actions/runs/26934863936

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- openlogi

---

openlogi
<pre>   Compiling derive_more v2.1.1
   Compiling qoi v0.4.1
error: failed to run custom build command for `media v0.1.0 (https://github.com/zed-industries/zed#eb2223c0)`

Caused by:
  process didn&#x27;t exit successfully: `/nix/build/nix-5674-2144162497/source/target/release/build/media-1283e96d2131f707/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-changed=src/bindings.h
  cargo:rerun-if-env-changed=TARGET
  cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS_x86_64-apple-darwin
  cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS_x86_64_apple_darwin
  cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS
  cargo:rerun-if-changed=src/bindings.h

  --- stderr

  thread &#x27;main&#x27; (120489) panicked at /nix/build/nix-5674-2144162497/openlogi-0.4.1-vendor/source-registry-0/bindgen-0.71.1/lib.rs:604:27:
  Unable to find libclang: &quot;couldn&#x27;t find any valid shared libraries matching: [&#x27;libclang.dylib&#x27;], set the `LIBCLANG_PATH` environment variable to a path where one of these files can be found (invalid: [])&quot;
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- openlogi

---

openlogi
<pre>   Compiling png v0.18.1
   Compiling http-body v1.0.1
error: failed to run custom build command for `media v0.1.0 (https://github.com/zed-industries/zed#eb2223c0)`

Caused by:
  process didn&#x27;t exit successfully: `/nix/build/nix-4107-1108643085/source/target/release/build/media-14a7f8fc273177ee/build-script-build` (exit status: 101)
  --- stdout
  cargo:rerun-if-changed=src/bindings.h
  cargo:rerun-if-env-changed=TARGET
  cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS_aarch64-apple-darwin
  cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS_aarch64_apple_darwin
  cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS
  cargo:rerun-if-changed=src/bindings.h

  --- stderr

  thread &#x27;main&#x27; (66382) panicked at /nix/build/nix-4107-1108643085/openlogi-0.4.1-vendor/source-registry-0/bindgen-0.71.1/lib.rs:604:27:
  Unable to find libclang: &quot;couldn&#x27;t find any valid shared libraries matching: [&#x27;libclang.dylib&#x27;], set the `LIBCLANG_PATH` environment variable to a path where one of these files can be found (invalid: [])&quot;
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
