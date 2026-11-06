From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apispec: 6.10.0 -> 6.10.1
Date: Fri, 06 Nov 2026 03:06:38 +0000
Message-ID: <583227.c6675755518@nixpkgs.nixlore.dev>
In-Reply-To: <583227@nixpkgs.nixlore.dev>
References: <583227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583227#issuecomment-6675755518
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583227`
Commit: [`3d06f081c4d2ead650c88379a98314a8e772d8df`](https://github.com/NixOS/nixpkgs/commit/3d06f081c4d2ead650c88379a98314a8e772d8df) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3d06f081c4d2ead650c88379a98314a8e772d8df..pull/583227/head))
Merge: [`b17e4799b57dfb2b525f66f33cff2552eaba0f65`](https://github.com/NixOS/nixpkgs/commit/b17e4799b57dfb2b525f66f33cff2552eaba0f65)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42154011036/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dpkmy0ziadvz8vk9vlk48c65majqwf20-python3.14-apispec-6.10.1 \
  /nix/store/1g5nszlggickirc5nxfakwfc479jmgxy-python3.13-apispec-6.10.1 \
  /nix/store/f8lrlhpybp4a9qykrfabhpbd9asb2wh9-python3.14-pyipv8-3.2.1 \
  /nix/store/qvhqcjayqfmp2f0zpc0z2gsxyr3yj2jv-python3.14-aiohttp-apispec-3.0.0b2-dist \
  /nix/store/qyjiwsml67n1idhgnbqh50n6s7r2q3a9-python3.14-pyipv8-3.2.1-dist \
  /nix/store/1zzvpgxkk5hhbbm2acq4k685ns2mx9wi-python3.13-aiohttp-apispec-3.0.0b2 \
  /nix/store/z76b8vhc5m68jpkq8japb6ps0p8559c7-python3.13-apiflask-3.1.3-dist \
  /nix/store/xrlp4d6f36qhxbcryqvzdswz2hl642jl-python3.14-apiflask-3.1.3-dist \
  /nix/store/sllym09kwfr694ybslmmc8accll5sapr-tribler-8.4.3 \
  /nix/store/ldy8bm271x5dxjjqzaml3s120fvjxlv5-python3.13-aiohttp-apispec-3.0.0b2-dist \
  /nix/store/r2la5bml221s6i1g82lw4i1pjj4wkv5n-python3.13-apiflask-3.1.3 \
  /nix/store/pmimssdps3580xwkd1f40mxsyqmakyj9-python3.13-pyipv8-3.2.1-dist \
  /nix/store/b2jk56d9g71wlnaskndi9d8993y0515l-python3.13-apispec-6.10.1-dist \
  /nix/store/l3jsqnk32ssrfnzqic2306ar2vqw3j0x-python3.14-aiohttp-apispec-3.0.0b2 \
  /nix/store/rvclq59zrnmdv8kla45vgrv32imzw9yc-python3.13-pyipv8-3.2.1 \
  /nix/store/9fxsys0w4kbxjz70kfq2692cxyycf9yb-tribler-8.4.3-dist \
  /nix/store/amj9r2qi4ar4zxwysxgd55c7mgmidqjq-python3.14-apiflask-3.1.3 \
  /nix/store/frl3smnq3ca3343ax95j232dix16fkp5-python3.14-apispec-6.10.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k2qfsgsi1x7ndvcxsvky18s130v1rg94-python3.14-pyipv8-3.2.1 \
  /nix/store/vmyk6hkja9c7g9758ia65q4y7632iqfb-python3.13-apispec-6.10.1 \
  /nix/store/avmiw8rhg9fw86afnyr9pylzagj8r3ik-python3.13-pyipv8-3.2.1 \
  /nix/store/j0czd3f471lwvjfkif9pda5q6z3rs72c-python3.13-apispec-6.10.1-dist \
  /nix/store/aq5nv5aiw9nnxzsz4lmmvph9wdqrscg2-python3.14-aiohttp-apispec-3.0.0b2-dist \
  /nix/store/6mmry0yy9i4hj9fsyy5lr343cgrdwc5p-python3.13-aiohttp-apispec-3.0.0b2 \
  /nix/store/np320d1f2kcdx7gz5civdr9rz77vpnwm-python3.14-apiflask-3.1.3-dist \
  /nix/store/6xbxkb2lvjqh2hrmv8zjzpayqj402qsp-python3.13-pyipv8-3.2.1-dist \
  /nix/store/3qaymmfi9s83i9wy6v6y0kvm979yjr9m-python3.14-apiflask-3.1.3 \
  /nix/store/h5z6cz6fq8mby4i7kc6wsh9sf0svl6w8-python3.14-apispec-6.10.1-dist \
  /nix/store/qhq8254kffbqbr0viigc58r9vr1i4dp7-python3.13-aiohttp-apispec-3.0.0b2-dist \
  /nix/store/s2mmrsg53qf7jk42fyjyg86np5sx0azi-python3.13-apiflask-3.1.3-dist \
  /nix/store/pf31m5y8yz24ca7z2dlklmd0g0g4rldb-python3.14-apispec-6.10.1 \
  /nix/store/7jlxvfavzan9sz5ly7l1qmjzhqx6hr0r-python3.14-pyipv8-3.2.1-dist \
  /nix/store/6w1nlm80a7i47ndj8fg4jlppf208lmpb-python3.14-aiohttp-apispec-3.0.0b2 \
  /nix/store/06pqyzzcq1800knq572spr0a9jm93djd-python3.13-apiflask-3.1.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gfy10bkxzb7kd72ry72v3dzicbiipwvi-python3.13-apispec-6.10.1 \
  /nix/store/08nxkkhl80lw3bdyfkb2kdx96q3z0i39-python3.14-apispec-6.10.1-dist \
  /nix/store/yg0flw80dfzwal4l5bd50zrk8qi4pndl-python3.14-apispec-6.10.1 \
  /nix/store/ik4603ds8nlckj5gp36fbmkc7wlbrz8y-python3.13-apispec-6.10.1-dist
```
---
### `x86_64-linux`

  :x: 3 packages failed to build:

- localstack
- python313Packages.apispec-webframeworks
- python314Packages.apispec-webframeworks

  :white_check_mark: 9 packages built:

- python313Packages.apispec
- python313Packages.aiohttp-apispec
- python313Packages.pyipv8
- python313Packages.apiflask
- python314Packages.apispec
- python314Packages.apiflask
- python314Packages.aiohttp-apispec
- python314Packages.pyipv8
- tribler

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- localstack
- python313Packages.apispec-webframeworks
- python314Packages.apispec-webframeworks
- tribler

  :white_check_mark: 8 packages built:

- python313Packages.apispec
- python313Packages.aiohttp-apispec
- python313Packages.pyipv8
- python313Packages.apiflask
- python314Packages.apispec
- python314Packages.apiflask
- python314Packages.aiohttp-apispec
- python314Packages.pyipv8

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- localstack
- python313Packages.apispec-webframeworks
- python314Packages.apispec-webframeworks

  :white_check_mark: 2 packages built:

- python313Packages.apispec
- python314Packages.apispec
