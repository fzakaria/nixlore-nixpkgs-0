From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] rauthy: 0.36.2 -> 0.37.1
Date: Thu, 08 Oct 2026 14:33:34 +0000
Message-ID: <562580.c6062194996@nixpkgs.nixlore.dev>
In-Reply-To: <562580@nixpkgs.nixlore.dev>
References: <562580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562580#issuecomment-6062194996
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 562580 --additional-package rauthy`
Commit: [`7d69b3c1e143536953d754721562064cc29f92e2`](https://github.com/NixOS/nixpkgs/commit/7d69b3c1e143536953d754721562064cc29f92e2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7d69b3c1e143536953d754721562064cc29f92e2..pull/562580/head))
Merge: [`63f21b6d4f2abd5f732bf6945df75e2573a3d1bc`](https://github.com/NixOS/nixpkgs/commit/63f21b6d4f2abd5f732bf6945df75e2573a3d1bc)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/37779469405

---
### `x86_64-linux`

  :x: 1 package failed to build:

- rauthy

---

Error logs: `x86_64-linux`

rauthy
<pre>   Compiling rauthy-derive v0.37.1 (/build/source/src/macros)
   Compiling filetime v0.2.29
   Compiling quoted_printable v0.5.2
   Compiling rauthy-data v0.37.1 (/build/source/src/data)
   Compiling email_address v0.2.9
   Compiling resolv-conf v0.7.6
   Compiling ipnetwork v0.21.1
error: failed to run custom build command for `rauthy-data v0.37.1 (/build/source/src/data)`

Caused by:
  process didn&#x27;t exit successfully: `/build/source/target/release/build/rauthy-data-46b9dbff89423baf/build-script-build` (exit status: 101)
  --- stdout
  cargo::rerun-if-changed=/build/source/src/data/../../assets/fido_mds/dataset.bin

  --- stderr

  thread &#x27;main&#x27; (22064) panicked at src/data/build.rs:48:5:
  assets/fido_mds/dataset.bin is missing and this is a release build. Run `just fido-mds-prep` to fetch it, then build again.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- rauthy

---

Error logs: `aarch64-linux`

rauthy
<pre>   Compiling ipnetwork v0.21.1
   Compiling resolv-conf v0.7.6
   Compiling rauthy-data v0.37.1 (/build/source/src/data)
   Compiling quoted_printable v0.5.2
   Compiling email_address v0.2.9
   Compiling strum v0.28.0
   Compiling lettre v0.11.23
error: failed to run custom build command for `rauthy-data v0.37.1 (/build/source/src/data)`

Caused by:
  process didn&#x27;t exit successfully: `/build/source/target/release/build/rauthy-data-b630fd012ae5408a/build-script-build` (exit status: 101)
  --- stdout
  cargo::rerun-if-changed=/build/source/src/data/../../assets/fido_mds/dataset.bin

  --- stderr

  thread &#x27;main&#x27; (21901) panicked at src/data/build.rs:48:5:
  assets/fido_mds/dataset.bin is missing and this is a release build. Run `just fido-mds-prep` to fetch it, then build again.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- rauthy

---

Error logs: `aarch64-darwin`

rauthy
<pre>   Compiling filetime v0.2.29
   Compiling resolv-conf v0.7.6
   Compiling quoted_printable v0.5.2
   Compiling ipnetwork v0.21.1
   Compiling email_address v0.2.9
   Compiling rauthy-data v0.37.1 (/nix/build/nix-4041-4218177509/source/src/data)
   Compiling lettre v0.11.23
error: failed to run custom build command for `rauthy-data v0.37.1 (/nix/build/nix-4041-4218177509/source/src/data)`

Caused by:
  process didn&#x27;t exit successfully: `/nix/build/nix-4041-4218177509/source/target/release/build/rauthy-data-dd88559c61507d5e/build-script-build` (exit status: 101)
  --- stdout
  cargo::rerun-if-changed=/nix/build/nix-4041-4218177509/source/src/data/../../assets/fido_mds/dataset.bin

  --- stderr

  thread &#x27;main&#x27; (124670) panicked at src/data/build.rs:48:5:
  assets/fido_mds/dataset.bin is missing and this is a release build. Run `just fido-mds-prep` to fetch it, then build again.
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
