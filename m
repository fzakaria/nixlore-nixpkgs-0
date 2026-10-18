From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ogre: 14.6.0 -> 14.6.1
Date: Sun, 18 Oct 2026 18:42:59 +0000
Message-ID: <575368.c6253682604@nixpkgs.nixlore.dev>
In-Reply-To: <575368@nixpkgs.nixlore.dev>
References: <575368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575368#issuecomment-6253682604
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575368`
Commit: [`0478a1ff52e48abd90c7d4e613a543855d06bd45`](https://github.com/NixOS/nixpkgs/commit/0478a1ff52e48abd90c7d4e613a543855d06bd45) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0478a1ff52e48abd90c7d4e613a543855d06bd45..pull/575368/head))
Merge: [`1a27f4ec7e85208a384df731a6b9e9e252da4713`](https://github.com/NixOS/nixpkgs/commit/1a27f4ec7e85208a384df731a6b9e9e252da4713)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/39145861350/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/ql694nvyg4mkh20agz1cgc0kd9y19jy2-opencv-4.13.0-cxxdev \
  /nix/store/zlprnnxxz9gimjhdmx5lqny07bw6xwlm-ogre-14.6.1 \
  /nix/store/4pr4h8bs6b0jhcap93ayz4906z0dzn9w-howdy-3.0.0 \
  /nix/store/d4w1sv0sx1xrh798sw87kg2hbawfxrbr-opencv-4.13.0 \
  /nix/store/ax5jc2nk32m21b3hd5k12vhlpgwcbnwp-opencv-4.13.0-package_tests \
  /nix/store/8497bgkv686a86vv863kmkw4cdjzk87i-opencv-4.13.0-package_tests \
  /nix/store/1a931i1gd1lb59vmhdzsnxj2sci3nd2c-cegui-0-unstable-2025-04-06 \
  /nix/store/vkf3ypxbf54wm7k25a4l07yl595xs9by-linux-enable-ir-emitter-6.1.2 \
  /nix/store/556hs4n923whkamf8sql550dsyd1f08x-opencv-4.13.0 \
  /nix/store/hnq40qwcsn2lmmwfy3kwcab0yinqp5qq-opencv-4.13.0-cxxdev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/4c7hpq1g0jrhpra1zyakfl27ngrdd9w6-ogre-14.6.1 \
  /nix/store/y3lwsr15bibfa1ws8jazx45b28ipdjlr-cegui-0-unstable-2025-04-06
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/8wsrz707cczslyvyw5v584c87s344ig9-ogre-14.6.1
```
---
### `x86_64-linux`
:white_check_mark: 6 packages built:

- cegui
- ogre (ogre_14)
- linux-enable-ir-emitter
- python314Packages.opencv4Full
- howdy
- python313Packages.opencv4Full

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- ogre (ogre_14)
- cegui

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- ogre (ogre_14)
