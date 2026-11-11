From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.esphome-glyphsets: 0.2.0 -> 0.2.1
Date: Wed, 11 Nov 2026 14:54:35 +0000
Message-ID: <584343.c6799121982@nixpkgs.nixlore.dev>
In-Reply-To: <584343@nixpkgs.nixlore.dev>
References: <584343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584343#issuecomment-6799121982
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584343`
Commit: [`89f2d26f4feb05b94c320feeea1a1f6d7c667419`](https://github.com/NixOS/nixpkgs/commit/89f2d26f4feb05b94c320feeea1a1f6d7c667419) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/89f2d26f4feb05b94c320feeea1a1f6d7c667419..pull/584343/head))
Merge: [`fd89f3d28f1d7047fc397595aa628501371f1c7c`](https://github.com/NixOS/nixpkgs/commit/fd89f3d28f1d7047fc397595aa628501371f1c7c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43040822337/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wfvrz84djnqdby31dllvd9zi9p4aggpw-python3.14-esphome-glyphsets-0.2.1-dist \
  /nix/store/ap14vmjzs6irkx4b7n7w25w6a213khlj-esphome-2026.10.1 \
  /nix/store/f5kp42v64dhs3xykng3ijklzcw120c12-python3.14-esphome-glyphsets-0.2.1 \
  /nix/store/pb5yx6pcmmgwkc9kq71rzdm5zghf7av7-esphome-device-builder-1.28.0 \
  /nix/store/2r3n5s2rlwqyrpka3mv9368cc22zj2l3-esphome-device-builder-1.28.0-dist \
  /nix/store/iyahzw5xdbml36j9zhmlvn06kmn6mlkx-python3.13-esphome-glyphsets-0.2.1 \
  /nix/store/6p7bfn3qy72xf1q52fznk34d689n4qz5-python3.13-esphome-glyphsets-0.2.1-dist \
  /nix/store/hyqb449hn3yy9p8i1pm0bhsjpj7c2mml-esphome-2026.10.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xf1v2xp745n5x7qjqvjx9p7v0ws4a13d-python3.14-esphome-glyphsets-0.2.1-dist \
  /nix/store/0mlmsdlz4nrgdawr03yakh9jjapb8rci-python3.14-esphome-glyphsets-0.2.1 \
  /nix/store/03y9hhxpamlla0sa9ahlizqv8a9qzi8s-python3.13-esphome-glyphsets-0.2.1 \
  /nix/store/2pc4k4627x770w4fb3vv0fklr2prf9mx-esphome-2026.10.1 \
  /nix/store/pa52anh8iilxcvw5sxdszxw6qfi7jzgz-esphome-device-builder-1.28.0 \
  /nix/store/5623df2l3sw1hijqw82796g4g8wjsabq-esphome-device-builder-1.28.0-dist \
  /nix/store/bmq3bymkz072hkn1l9mxqn7z8nfjjgb2-esphome-2026.10.1-dist \
  /nix/store/16vm54mz738jy6jb3dj4hbk7flkix5fw-python3.13-esphome-glyphsets-0.2.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d0wf8vip57xfwwpz470hlkvg5rh9d21y-esphome-2026.10.1 \
  /nix/store/cvr71d39a5k49zd054h05b2bzmhfykn7-python3.14-esphome-glyphsets-0.2.1-dist \
  /nix/store/9yb1iw38g6jj6v1gmsadis1lkq05ln8f-python3.13-esphome-glyphsets-0.2.1 \
  /nix/store/c4xv58nvk4z9ywwdh712diq7vdpxc6b8-python3.14-esphome-glyphsets-0.2.1 \
  /nix/store/g0x3k0ahkkza9k2mc73scjvrah4j3dqn-esphome-device-builder-1.28.0-dist \
  /nix/store/lsnbb6d6fx2kxljvfmwmyry7qvnca55r-esphome-device-builder-1.28.0 \
  /nix/store/kz23f294rhwyj061igm9mk03058jwqh9-esphome-2026.10.1-dist \
  /nix/store/ywajabdwxq8qy5k1kmd82fh3gv1w6jwf-python3.13-esphome-glyphsets-0.2.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.esphome-glyphsets
- python314Packages.esphome-glyphsets
- esphome
- esphome-device-builder

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.esphome-glyphsets
- python314Packages.esphome-glyphsets
- esphome
- esphome-device-builder

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- esphome
- esphome-device-builder
- python313Packages.esphome-glyphsets
- python314Packages.esphome-glyphsets
