From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] http-nu: init at 0.5.0
Date: Thu, 06 Nov 2025 09:20:05 +0000
Message-ID: <458947.c3496101700@nixpkgs.nixlore.dev>
In-Reply-To: <458947@nixpkgs.nixlore.dev>
References: <458947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458947#issuecomment-3496101700
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458947`
Commit: [`1642eacf725420005e2cf9c9ed39dfdbdcabca70`](https://github.com/NixOS/nixpkgs/commit/1642eacf725420005e2cf9c9ed39dfdbdcabca70) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1642eacf725420005e2cf9c9ed39dfdbdcabca70..pull/458947/head))
Merge: [`15c6bd2c2dfbe61ea65578a0ba9716e503ecf53d`](https://github.com/NixOS/nixpkgs/commit/15c6bd2c2dfbe61ea65578a0ba9716e503ecf53d)

Logs: https://github.com/iedame/nixpkgs-review-gha/actions/runs/19130351941

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- http-nu

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- http-nu

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- http-nu

---

Error logs: `x86_64-darwin`

http-nu
<pre>   Compiling sys-locale v0.3.2
   Compiling erased-serde v0.4.8
   Compiling zeroize v1.8.2
   Compiling fs_extra v1.3.0
   Compiling dunce v1.0.5
   Compiling nu-utils v0.108.0
   Compiling aws-lc-sys v0.32.3
   Compiling dirs-sys v0.5.0
   Compiling objc2-io-kit v0.3.2
   Compiling itertools v0.14.0
error: failed to run custom build command for `libproc v0.14.11`

Caused by:
  process didn&#x27;t exit successfully: `/nix/build/nix-7054-1758958356/source/target/release/build/libproc-a9166c386465ef44/build-script-build` (exit status: 101)
  --- stderr

  thread &#x27;main&#x27; panicked at /nix/build/nix-7054-1758958356/http-nu-0.5.0-vendor/bindgen-0.72.1/lib.rs:616:27:
  Unable to find libclang: &quot;couldn&#x27;t find any valid shared libraries matching: [&#x27;libclang.dylib&#x27;], set the `LIBCLANG_PATH` environment variable to a path where one of these files can be found (invalid: [])&quot;
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- http-nu

---

Error logs: `aarch64-darwin`

http-nu
<pre>   Compiling ref-cast v1.0.25
   Compiling zeroize v1.8.2
   Compiling erased-serde v0.4.8
   Compiling owo-colors v4.2.3
   Compiling dunce v1.0.5
   Compiling sys-locale v0.3.2
   Compiling nu-utils v0.108.0
   Compiling aws-lc-sys v0.32.3
   Compiling dirs-sys v0.5.0
   Compiling objc2-io-kit v0.3.2
error: failed to run custom build command for `libproc v0.14.11`

Caused by:
  process didn&#x27;t exit successfully: `/nix/build/nix-6257-4073133899/source/target/release/build/libproc-e49be16676325bae/build-script-build` (exit status: 101)
  --- stderr

  thread &#x27;main&#x27; panicked at /nix/build/nix-6257-4073133899/http-nu-0.5.0-vendor/bindgen-0.72.1/lib.rs:616:27:
  Unable to find libclang: &quot;couldn&#x27;t find any valid shared libraries matching: [&#x27;libclang.dylib&#x27;], set the `LIBCLANG_PATH` environment variable to a path where one of these files can be found (invalid: [])&quot;
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
