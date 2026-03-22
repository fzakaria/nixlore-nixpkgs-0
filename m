From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitcomet: add darwin support
Date: Sun, 22 Mar 2026 08:01:27 +0000
Message-ID: <501784.c4105759884@nixpkgs.nixlore.dev>
In-Reply-To: <501784@nixpkgs.nixlore.dev>
References: <501784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501784#issuecomment-4105759884
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501784`
Commit: [`700eb2c36cb48329ae7425d97bc1c1d581f6577b`](https://github.com/NixOS/nixpkgs/commit/700eb2c36cb48329ae7425d97bc1c1d581f6577b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/700eb2c36cb48329ae7425d97bc1c1d581f6577b..pull/501784/head))
Merge: [`111297e5e53b54c117dc167c77d95849155aede5`](https://github.com/NixOS/nixpkgs/commit/111297e5e53b54c117dc167c77d95849155aede5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23398608276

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
  cargo:rerun-if-changed=/nix/build/nix-15928-573650749/gitcomet-0.1.7-vendor/source-registry-0/gpui-0.2.2/src/scene.rs
  cargo:rerun-if-changed=/nix/build/nix-15928-573650749/gitcomet-0.1.7-vendor/source-registry-0/gpui-0.2.2/src/geometry.rs
  cargo:rerun-if-changed=/nix/build/nix-15928-573650749/gitcomet-0.1.7-vendor/source-registry-0/gpui-0.2.2/src/color.rs
  cargo:rerun-if-changed=/nix/build/nix-15928-573650749/gitcomet-0.1.7-vendor/source-registry-0/gpui-0.2.2/src/window.rs
  cargo:rerun-if-changed=/nix/build/nix-15928-573650749/gitcomet-0.1.7-vendor/source-registry-0/gpui-0.2.2/src/platform.rs
  cargo:rerun-if-changed=/nix/build/nix-15928-573650749/gitcomet-0.1.7-vendor/source-registry-0/gpui-0.2.2/src/platform/mac/metal_renderer.rs
  cargo:rerun-if-changed=./src/platform/mac/shaders.metal
  cargo::error=metal shader compilation failed:
  error: tool &#x27;metal&#x27; not found

  --- stderr
  Failed to run rustfmt: No such file or directory (os error 2) (non-fatal, continuing)
warning: build failed, waiting for other jobs to finish...</pre>
