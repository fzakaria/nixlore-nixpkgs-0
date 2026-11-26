From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiorwlock: 1.5.1 -> 1.6.0
Date: Thu, 26 Nov 2026 04:52:33 +0000
Message-ID: <592715.c7182979540@nixpkgs.nixlore.dev>
In-Reply-To: <592715@nixpkgs.nixlore.dev>
References: <592715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592715#issuecomment-7182979540
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592715`
Commit: [`276933b117537575c9de927e7f598e39953ccbb3`](https://github.com/NixOS/nixpkgs/commit/276933b117537575c9de927e7f598e39953ccbb3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/276933b117537575c9de927e7f598e39953ccbb3..pull/592715/head))
Merge: [`2d0776da9fc4ddf20815bb1f976cbdebeab9b3e8`](https://github.com/NixOS/nixpkgs/commit/2d0776da9fc4ddf20815bb1f976cbdebeab9b3e8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45756588761/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hbmzrsz05373zqy60h1m7w5rnar94x78-python3.13-aiorwlock-1.6.0 \
  /nix/store/75f9k4c014qgrp7ddx84aw2bj5f6ncxz-python3.14-aiorwlock-1.6.0 \
  /nix/store/bkxxdlv1ccbdzis831jr9yb907b6i5zb-python3.13-aiorwlock-1.6.0-dist \
  /nix/store/iqpvf6diwj4c3gcyjmyzmmn79qmar91n-python3.14-aiorwlock-1.6.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fsa0a5xn1f9wfsw072srry69i9dxqqdv-python3.14-aiorwlock-1.6.0 \
  /nix/store/kavyhg395jx4kz9fpa2irxgz1pj9yp1q-python3.13-aiorwlock-1.6.0-dist \
  /nix/store/yrvgx9m89j4sx7k0s1a8sp607b69aznx-python3.14-aiorwlock-1.6.0-dist \
  /nix/store/8hd4l0qxymfnz2giqs27g4phh885q0h1-python3.13-aiorwlock-1.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pb2flk6lpq3jgsxcmxianxg5lhcww20m-python3.14-aiorwlock-1.6.0 \
  /nix/store/lgdf9qqkmci3s5sxqpgdss3z2b6967bi-python3.13-aiorwlock-1.6.0-dist \
  /nix/store/mh9f4adw923gghrdrrcqdy60f897670k-python3.14-aiorwlock-1.6.0-dist \
  /nix/store/74kk3d7lmx1qahbk5lcaaf675zp76yqf-python3.13-aiorwlock-1.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.aiorwlock
- python314Packages.aiorwlock

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.aiorwlock
- python313Packages.aiorwlock

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.aiorwlock
- python314Packages.aiorwlock
