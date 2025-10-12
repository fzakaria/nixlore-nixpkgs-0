From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mise: 2025.9.10 -> 2025.10.7
Date: Sun, 12 Oct 2025 19:36:52 +0000
Message-ID: <451434.c3395272476@nixpkgs.nixlore.dev>
In-Reply-To: <451434@nixpkgs.nixlore.dev>
References: <451434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451434#issuecomment-3395272476
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451434`
Commit: [`eaecc88f237eb61bde55c058cbc3331bb1b54cda`](https://github.com/NixOS/nixpkgs/commit/eaecc88f237eb61bde55c058cbc3331bb1b54cda) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eaecc88f237eb61bde55c058cbc3331bb1b54cda..pull/451434/head))
Merge: [`ec4b275343dda86a09dcbeddaa40c3f2cabbf6bd`](https://github.com/NixOS/nixpkgs/commit/ec4b275343dda86a09dcbeddaa40c3f2cabbf6bd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18448178105

---
### `x86_64-linux`

  :x: 1 package failed to build:

- mise

---

Error logs: `x86_64-linux`

mise
<pre>  cargo:rerun-if-env-changed=AWS_LC_SYS_CMAKE_BUILDER_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_CMAKE_BUILDER
  cargo:rerun-if-env-changed=AWS_LC_SYS_NO_PREGENERATED_SRC_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_NO_PREGENERATED_SRC
  cargo:rerun-if-env-changed=AWS_LC_SYS_EFFECTIVE_TARGET_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_EFFECTIVE_TARGET
  cargo:rerun-if-env-changed=AWS_LC_SYS_STATIC_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_STATIC
  cargo:rerun-if-env-changed=AWS_LC_SYS_CMAKE_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_CMAKE
  cargo:rerun-if-env-changed=CMAKE_x86_64_unknown_linux_gnu
  cargo:rerun-if-env-changed=CMAKE

  --- stderr
  Missing dependency: cmake

  thread &#x27;main&#x27; panicked at /build/mise-2025.10.7-vendor/aws-lc-sys-0.32.2/builder/main.rs:463:40:
  called `Result::unwrap()` on an `Err` value: &quot;Required build dependency is missing. Halting build.&quot;
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- mise

---

Error logs: `aarch64-linux`

mise
<pre>  cargo:rerun-if-env-changed=AWS_LC_SYS_CMAKE_BUILDER_aarch64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_CMAKE_BUILDER
  cargo:rerun-if-env-changed=AWS_LC_SYS_NO_PREGENERATED_SRC_aarch64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_NO_PREGENERATED_SRC
  cargo:rerun-if-env-changed=AWS_LC_SYS_EFFECTIVE_TARGET_aarch64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_EFFECTIVE_TARGET
  cargo:rerun-if-env-changed=AWS_LC_SYS_STATIC_aarch64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_STATIC
  cargo:rerun-if-env-changed=AWS_LC_SYS_CMAKE_aarch64_unknown_linux_gnu
  cargo:rerun-if-env-changed=AWS_LC_SYS_CMAKE
  cargo:rerun-if-env-changed=CMAKE_aarch64_unknown_linux_gnu
  cargo:rerun-if-env-changed=CMAKE

  --- stderr
  Missing dependency: cmake

  thread &#x27;main&#x27; panicked at /build/mise-2025.10.7-vendor/aws-lc-sys-0.32.2/builder/main.rs:463:40:
  called `Result::unwrap()` on an `Err` value: &quot;Required build dependency is missing. Halting build.&quot;
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mise

---

Error logs: `x86_64-darwin`

mise
<pre>  cargo:rerun-if-env-changed=AWS_LC_SYS_CMAKE_BUILDER_x86_64_apple_darwin
  cargo:rerun-if-env-changed=AWS_LC_SYS_CMAKE_BUILDER
  cargo:rerun-if-env-changed=AWS_LC_SYS_NO_PREGENERATED_SRC_x86_64_apple_darwin
  cargo:rerun-if-env-changed=AWS_LC_SYS_NO_PREGENERATED_SRC
  cargo:rerun-if-env-changed=AWS_LC_SYS_EFFECTIVE_TARGET_x86_64_apple_darwin
  cargo:rerun-if-env-changed=AWS_LC_SYS_EFFECTIVE_TARGET
  cargo:rerun-if-env-changed=AWS_LC_SYS_STATIC_x86_64_apple_darwin
  cargo:rerun-if-env-changed=AWS_LC_SYS_STATIC
  cargo:rerun-if-env-changed=AWS_LC_SYS_CMAKE_x86_64_apple_darwin
  cargo:rerun-if-env-changed=AWS_LC_SYS_CMAKE
  cargo:rerun-if-env-changed=CMAKE_x86_64_apple_darwin
  cargo:rerun-if-env-changed=CMAKE

  --- stderr
  Missing dependency: cmake

  thread &#x27;main&#x27; panicked at /nix/build/nix-13545-670433201/mise-2025.10.7-vendor/aws-lc-sys-0.32.2/builder/main.rs:463:40:
  called `Result::unwrap()` on an `Err` value: &quot;Required build dependency is missing. Halting build.&quot;
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mise

---

Error logs: `aarch64-darwin`

mise
<pre>  cargo:rerun-if-env-changed=AWS_LC_SYS_CMAKE_BUILDER_aarch64_apple_darwin
  cargo:rerun-if-env-changed=AWS_LC_SYS_CMAKE_BUILDER
  cargo:rerun-if-env-changed=AWS_LC_SYS_NO_PREGENERATED_SRC_aarch64_apple_darwin
  cargo:rerun-if-env-changed=AWS_LC_SYS_NO_PREGENERATED_SRC
  cargo:rerun-if-env-changed=AWS_LC_SYS_EFFECTIVE_TARGET_aarch64_apple_darwin
  cargo:rerun-if-env-changed=AWS_LC_SYS_EFFECTIVE_TARGET
  cargo:rerun-if-env-changed=AWS_LC_SYS_STATIC_aarch64_apple_darwin
  cargo:rerun-if-env-changed=AWS_LC_SYS_STATIC
  cargo:rerun-if-env-changed=AWS_LC_SYS_CMAKE_aarch64_apple_darwin
  cargo:rerun-if-env-changed=AWS_LC_SYS_CMAKE
  cargo:rerun-if-env-changed=CMAKE_aarch64_apple_darwin
  cargo:rerun-if-env-changed=CMAKE

  --- stderr
  Missing dependency: cmake

  thread &#x27;main&#x27; panicked at /nix/build/nix-10828-2923870828/mise-2025.10.7-vendor/aws-lc-sys-0.32.2/builder/main.rs:463:40:
  called `Result::unwrap()` on an `Err` value: &quot;Required build dependency is missing. Halting build.&quot;
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>
