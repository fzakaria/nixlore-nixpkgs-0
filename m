From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rio: 0.2.20 -> 0.2.21
Date: Thu, 17 Jul 2025 21:28:55 +0000
Message-ID: <425955.c3085546948@nixpkgs.nixlore.dev>
In-Reply-To: <425955@nixpkgs.nixlore.dev>
References: <425955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425955#issuecomment-3085546948
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sandboxing issue.

## `nixpkgs-review` result for [#425955](https://github.com/NixOS/nixpkgs/pull/425955)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 425955  -p rio`

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16333698699

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- rio
- rio.terminfo (rio.terminfo.terminfo)

---

Error logs: `x86_64-darwin`

rio
<pre>  cargo:rustc-check-cfg=cfg(free_unix)
  cargo:rustc-check-cfg=cfg(redox)
  cargo:rustc-check-cfg=cfg(x11_platform)
  cargo:rustc-check-cfg=cfg(wayland_platform)
  cargo:rustc-check-cfg=cfg(orbital_platform)
  cargo:rustc-check-cfg=cfg(unreleased_changelogs)
  cargo:rustc-link-lib=framework=System
  cargo:rerun-if-changed=src/platform_impl/macos/dispatch.h
  cargo:rerun-if-env-changed=TARGET
  cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS_x86_64-apple-darwin
  cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS_x86_64_apple_darwin
  cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS
  cargo:rerun-if-changed=src/platform_impl/macos/dispatch.h

  --- stderr

  thread 'main' panicked at /nix/build/nix-build-rio-0.2.21.drv-0/rio-0.2.21-vendor/bindgen-0.70.1/lib.rs:622:27:
  Unable to find libclang: "couldn't find any valid shared libraries matching: ['libclang.dylib'], set the `LIBCLANG_PATH` environment variable to a path where one of these files can be found (invalid: [])"
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- rio
- rio.terminfo (rio.terminfo.terminfo)

---

Error logs: `aarch64-darwin`

rio
<pre>  cargo:rustc-check-cfg=cfg(free_unix)
  cargo:rustc-check-cfg=cfg(redox)
  cargo:rustc-check-cfg=cfg(x11_platform)
  cargo:rustc-check-cfg=cfg(wayland_platform)
  cargo:rustc-check-cfg=cfg(orbital_platform)
  cargo:rustc-check-cfg=cfg(unreleased_changelogs)
  cargo:rustc-link-lib=framework=System
  cargo:rerun-if-changed=src/platform_impl/macos/dispatch.h
  cargo:rerun-if-env-changed=TARGET
  cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS_aarch64-apple-darwin
  cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS_aarch64_apple_darwin
  cargo:rerun-if-env-changed=BINDGEN_EXTRA_CLANG_ARGS
  cargo:rerun-if-changed=src/platform_impl/macos/dispatch.h

  --- stderr

  thread 'main' panicked at /nix/build/nix-build-rio-0.2.21.drv-0/rio-0.2.21-vendor/bindgen-0.70.1/lib.rs:622:27:
  Unable to find libclang: "couldn't find any valid shared libraries matching: ['libclang.dylib'], set the `LIBCLANG_PATH` environment variable to a path where one of these files can be found (invalid: [])"
  note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
warning: build failed, waiting for other jobs to finish...</pre>

## `nixpkgs-review` result for [#425955](https://github.com/NixOS/nixpkgs/pull/425955)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 425955  -p rio`

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16333701138

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 2 packages built:

- rio
- rio.terminfo (rio.terminfo.terminfo)

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 2 packages built:

- rio
- rio.terminfo (rio.terminfo.terminfo)
