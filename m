From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastjet: 3.5.1 -> 3.5.3
Date: Fri, 30 Oct 2026 12:06:44 +0000
Message-ID: <579241.c6522365482@nixpkgs.nixlore.dev>
In-Reply-To: <579241@nixpkgs.nixlore.dev>
References: <579241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579241#issuecomment-6522365482
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579241`
Commit: [`5cb815bb491d0343f58acb44c1e222c30f7f319f`](https://github.com/NixOS/nixpkgs/commit/5cb815bb491d0343f58acb44c1e222c30f7f319f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5cb815bb491d0343f58acb44c1e222c30f7f319f..pull/579241/head))
Merge: [`310f32edd9bc0c1feefa592918c8218c2dd10307`](https://github.com/NixOS/nixpkgs/commit/310f32edd9bc0c1feefa592918c8218c2dd10307)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41041052837/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5z4d2damw3j52kvr979ijab50d6n79pk-pythia-8.317 \
  /nix/store/8dp848dnkhash7bjhjr7v0nzlk1328zc-fastjet-3.5.3 \
  /nix/store/xymvwvaj3iqa3qnw2qgzjwmcav4yv9wb-herwig-7.3.0 \
  /nix/store/rwr5j6pampqp8v8apz1hxp814ns95sxh-sacrifice-1.0.0 \
  /nix/store/ahan4vqd1nv7m1n7mqfyjs6ywm3f0n89-thepeg-2.3.0 \
  /nix/store/ml4zpy6cbij73adsm2fq43binkvjr7az-fastjet-contrib-1.101 \
  /nix/store/i33bfxbacfkf28fjfxljf1za9wc32adb-rivet-4.1.3 \
  /nix/store/xklgd5j3fxp6q9p9q42dyppk7wza1ag1-rivet-4.1.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l6imbpw1wzjs39glhidfra11pj74699l-pythia-8.317 \
  /nix/store/2pxx5gks3aa6yrwd3ybcyrpw0wggqr14-fastjet-3.5.3 \
  /nix/store/f1aflz8l66mv1hql143nkkrn9c7ff5sw-rivet-4.1.3 \
  /nix/store/sq0kwgkgx1l9s9085s0vcamfgf3hdz0a-rivet-4.1.3 \
  /nix/store/g84z1kw2grd2g7px4y2vcg5g67im3vkm-thepeg-2.3.0 \
  /nix/store/10q5hfynzrphgibq1zwi28bwy02mjiz8-sacrifice-1.0.0 \
  /nix/store/q66rxzrb2xncjfs0gpxnazq5n1f3ryy8-fastjet-contrib-1.101
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7mp932di5k7z4fxlyv3hqi6hsklrpl8c-fastjet-contrib-1.101 \
  /nix/store/bnw35jdiff45q29jqlmzqxdn48iqfpdh-fastjet-3.5.3 \
  /nix/store/c413dbjr6cj70mqf96hxv3l7najjr56z-rivet-4.1.3 \
  /nix/store/fbsxg4kavs5jkqvvvr0x2dz86lcmk6c7-pythia-8.317 \
  /nix/store/m0ms1jh75mdfhmjb714p4slr7z1p73ic-rivet-4.1.3
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- fastjet
- fastjet-contrib
- pythia
- rivet (python314Packages.rivet)
- herwig
- sacrifice
- thepeg
- python313Packages.rivet

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- fastjet
- fastjet-contrib
- pythia
- rivet (python314Packages.rivet)
- thepeg
- sacrifice
- python313Packages.rivet

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- fastjet
- fastjet-contrib
- pythia
- python313Packages.rivet
- rivet (python314Packages.rivet)
