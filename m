From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] modrinth-app-unwrapped: 0.10.5 -> 0.10.23
Date: Mon, 01 Dec 2025 18:10:49 +0000
Message-ID: <466573.c3598119782@nixpkgs.nixlore.dev>
In-Reply-To: <466573@nixpkgs.nixlore.dev>
References: <466573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466573#issuecomment-3598119782
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466573`
Commit: [`07ee2e24fec9edb3a48a65c097e78da19290224e`](https://github.com/NixOS/nixpkgs/commit/07ee2e24fec9edb3a48a65c097e78da19290224e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/07ee2e24fec9edb3a48a65c097e78da19290224e..pull/466573/head))
Merge: [`b2abab57ca05d02f9b961a883548e6ab528b4432`](https://github.com/NixOS/nixpkgs/commit/b2abab57ca05d02f9b961a883548e6ab528b4432)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/19813308666

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- modrinth-app
- modrinth-app-unwrapped

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- modrinth-app
- modrinth-app-unwrapped

---

Error logs: `x86_64-darwin`

modrinth-app-unwrapped
<pre>   Compiling serde_cbor v0.11.2
   Compiling utoipa v5.4.0
   Compiling tungstenite v0.27.0
   Compiling notify v8.2.0
error: failed to run custom build command for `cidre v0.11.3`

Caused by:
  process didn&#x27;t exit successfully: `/nix/build/nix-7412-3367346614/source/target/release/build/cidre-82a30b9e8c27826a/build-script-build` (exit status: 101)
  --- stdout
  cargo:rustc-link-lib=clang_rt.osx
  cargo:rustc-link-search=/nix/store/fvj17s7clsf2n4rhyq0qqcrqhzybdqrz-clang-wrapper-21.1.2/resource-root/lib/darwin
  cargo:rerun-if-changed=./pomace/

  --- stderr

  thread &#x27;main&#x27; (215163) panicked at /nix/build/nix-7412-3367346614/modrinth-app-unwrapped-0.10.21-vendor/cidre-0.11.3/build.rs:131:14:
  called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: &quot;No such file or directory&quot; }
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
       Error failed to build app: failed to build app</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- modrinth-app
- modrinth-app-unwrapped

---

Error logs: `aarch64-darwin`

modrinth-app-unwrapped
<pre>   Compiling serde_cbor v0.11.2
   Compiling tracing-subscriber v0.3.20
   Compiling notify v8.2.0
   Compiling zopfli v0.8.2
error: failed to run custom build command for `cidre v0.11.3`

Caused by:
  process didn&#x27;t exit successfully: `/nix/build/nix-14596-1689605405/source/target/release/build/cidre-5bfc87287549a064/build-script-build` (exit status: 101)
  --- stdout
  cargo:rustc-link-lib=clang_rt.osx
  cargo:rustc-link-search=/nix/store/qk20nysrc2170f1mal5k6r0axqn6jmfj-clang-wrapper-21.1.2/resource-root/lib/darwin
  cargo:rerun-if-changed=./pomace/

  --- stderr

  thread &#x27;main&#x27; (164539) panicked at /nix/build/nix-14596-1689605405/modrinth-app-unwrapped-0.10.21-vendor/cidre-0.11.3/build.rs:131:14:
  called `Result::unwrap()` on an `Err` value: Os { code: 2, kind: NotFound, message: &quot;No such file or directory&quot; }
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...
       Error failed to build app: failed to build app</pre>
