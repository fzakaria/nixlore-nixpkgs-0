From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ogre: 14.6.1 -> 14.6.2
Date: Sun, 25 Oct 2026 00:43:24 +0000
Message-ID: <578431.c6391551505@nixpkgs.nixlore.dev>
In-Reply-To: <578431@nixpkgs.nixlore.dev>
References: <578431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578431#issuecomment-6391551505
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578431`
Commit: [`28d11d32d22c8fce9b4c3b885ba6e31d5b76be45`](https://github.com/NixOS/nixpkgs/commit/28d11d32d22c8fce9b4c3b885ba6e31d5b76be45) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/28d11d32d22c8fce9b4c3b885ba6e31d5b76be45..pull/578431/head))
Merge: [`1e719c40b33aee1f20f7f5d4112db7d16214a2dc`](https://github.com/NixOS/nixpkgs/commit/1e719c40b33aee1f20f7f5d4112db7d16214a2dc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40139518247/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qb46p72zl1f8v9vl46bjdpxp9dj93xx9-opencv-4.13.0-cxxdev \
  /nix/store/8gkhzsca1nc2qymraxlh9r7qrfscll7v-ogre-14.6.2 \
  /nix/store/grkd99584y26jm4iq5qcicdninrk6hk6-howdy-3.0.0 \
  /nix/store/kc6dmzzaag0488wyx4illg6yz1qxzw9c-opencv-4.13.0 \
  /nix/store/f3ppq9bj8938bf7n568njp14dl3yv4y1-opencv-4.13.0-package_tests \
  /nix/store/b5dsa6lzky46y8jq1c5awpdhxqx14zvc-opencv-4.13.0-package_tests \
  /nix/store/lcmpyv5dpqwhmq05a1g0i3342k3njdj2-cegui-0-unstable-2025-04-06 \
  /nix/store/882r09krv8l3q5b7c52fjyrxbhr4fzry-linux-enable-ir-emitter-6.1.2 \
  /nix/store/fxiw398bfa9l4x1xzbiv38y1gzp57pkg-opencv-4.13.0 \
  /nix/store/qkfky1flz3b3hnfgh7yy2i2v7mlddyjr-opencv-4.13.0-cxxdev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wcfh65wlmsi3s7sb2yg4m1d7f6c5bhrp-ogre-14.6.2 \
  /nix/store/lwd6j19bvg7c4mwbw4r1wk80yld86450-cegui-0-unstable-2025-04-06
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z1k32gvg2bq7dk8ph6rxavyn0l0g0pnv-ogre-14.6.2
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- cegui
- ogre (ogre_14)
- python313Packages.opencv4Full
- python314Packages.opencv4Full
- linux-enable-ir-emitter
- howdy

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ogre (ogre_14)
- cegui

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ogre (ogre_14)
