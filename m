From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitcomet: add darwin support
Date: Fri, 20 Mar 2026 23:51:02 +0000
Message-ID: <501784.c4101499886@nixpkgs.nixlore.dev>
In-Reply-To: <501784@nixpkgs.nixlore.dev>
References: <501784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501784#issuecomment-4101499886
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501784`
Commit: [`01f3b23b1e6efeba70ec8e8ec9b3f50d68f05f5c`](https://github.com/NixOS/nixpkgs/commit/01f3b23b1e6efeba70ec8e8ec9b3f50d68f05f5c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/01f3b23b1e6efeba70ec8e8ec9b3f50d68f05f5c..pull/501784/head))
Merge: [`cdafda247f2081255fa2262384c2099b6f7bb2b8`](https://github.com/NixOS/nixpkgs/commit/cdafda247f2081255fa2262384c2099b6f7bb2b8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23366746815

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501784-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/13axg0ma52lgqm128bwm6vvdcxr00vrp-gitcomet-0.1.6
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501784-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d5by2nns0b9kbrkqi8pzqf9jbslyw3li-gitcomet-0.1.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gitcomet

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gitcomet

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gitcomet

---

Error logs: `x86_64-darwin`

gitcomet
<pre>  cargo:rerun-if-changed=/nix/store/4dlf3659knm8b3qh55nb05fkkzvbdqd2-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/dispatch/once.h
  cargo:rerun-if-changed=/nix/store/4dlf3659knm8b3qh55nb05fkkzvbdqd2-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/dispatch/data.h
  cargo:rerun-if-changed=/nix/store/4dlf3659knm8b3qh55nb05fkkzvbdqd2-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/dispatch/io.h
  cargo:rerun-if-changed=/nix/store/4dlf3659knm8b3qh55nb05fkkzvbdqd2-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/dispatch/workloop.h
  cargo:rerun-if-changed=/nix/store/4dlf3659knm8b3qh55nb05fkkzvbdqd2-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/dispatch/dispatch_swift_shims.h
  cargo:rerun-if-changed=/nix/store/4dlf3659knm8b3qh55nb05fkkzvbdqd2-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/dispatch/source.h
  cargo:rerun-if-changed=/nix/build/nix-20668-2333593661/gitcomet-0.1.6-vendor/source-registry-0/gpui-0.2.2/src/scene.rs
  cargo:rerun-if-changed=/nix/build/nix-20668-2333593661/gitcomet-0.1.6-vendor/source-registry-0/gpui-0.2.2/src/geometry.rs
  cargo:rerun-if-changed=/nix/build/nix-20668-2333593661/gitcomet-0.1.6-vendor/source-registry-0/gpui-0.2.2/src/color.rs
  cargo:rerun-if-changed=/nix/build/nix-20668-2333593661/gitcomet-0.1.6-vendor/source-registry-0/gpui-0.2.2/src/window.rs
  cargo:rerun-if-changed=/nix/build/nix-20668-2333593661/gitcomet-0.1.6-vendor/source-registry-0/gpui-0.2.2/src/platform.rs
  cargo:rerun-if-changed=/nix/build/nix-20668-2333593661/gitcomet-0.1.6-vendor/source-registry-0/gpui-0.2.2/src/platform/mac/metal_renderer.rs
  cargo:rerun-if-changed=./src/platform/mac/shaders.metal
  cargo::error=metal shader compilation failed:
  error: tool &#x27;metal&#x27; not found

  --- stderr
  Failed to run rustfmt: No such file or directory (os error 2) (non-fatal, continuing)
warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- gitcomet

---

Error logs: `aarch64-darwin`

gitcomet
<pre>  cargo:rerun-if-changed=/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/dispatch/once.h
  cargo:rerun-if-changed=/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/dispatch/data.h
  cargo:rerun-if-changed=/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/dispatch/io.h
  cargo:rerun-if-changed=/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/dispatch/workloop.h
  cargo:rerun-if-changed=/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/dispatch/dispatch_swift_shims.h
  cargo:rerun-if-changed=/nix/store/q2dccg26bm7bn6ia1q30qkl5jck7wwgb-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/dispatch/source.h
  cargo:rerun-if-changed=/nix/build/nix-33374-3448152553/gitcomet-0.1.6-vendor/source-registry-0/gpui-0.2.2/src/scene.rs
  cargo:rerun-if-changed=/nix/build/nix-33374-3448152553/gitcomet-0.1.6-vendor/source-registry-0/gpui-0.2.2/src/geometry.rs
  cargo:rerun-if-changed=/nix/build/nix-33374-3448152553/gitcomet-0.1.6-vendor/source-registry-0/gpui-0.2.2/src/color.rs
  cargo:rerun-if-changed=/nix/build/nix-33374-3448152553/gitcomet-0.1.6-vendor/source-registry-0/gpui-0.2.2/src/window.rs
  cargo:rerun-if-changed=/nix/build/nix-33374-3448152553/gitcomet-0.1.6-vendor/source-registry-0/gpui-0.2.2/src/platform.rs
  cargo:rerun-if-changed=/nix/build/nix-33374-3448152553/gitcomet-0.1.6-vendor/source-registry-0/gpui-0.2.2/src/platform/mac/metal_renderer.rs
  cargo:rerun-if-changed=./src/platform/mac/shaders.metal
  cargo::error=metal shader compilation failed:
  error: tool &#x27;metal&#x27; not found

  --- stderr
  Failed to run rustfmt: No such file or directory (os error 2) (non-fatal, continuing)
warning: build failed, waiting for other jobs to finish...</pre>
