From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jianpu-ly: 1.889 -> 1.891
Date: Fri, 30 Oct 2026 22:07:53 +0000
Message-ID: <543002.c6534527969@nixpkgs.nixlore.dev>
In-Reply-To: <543002@nixpkgs.nixlore.dev>
References: <543002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543002#issuecomment-6534527969
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 543002`
Commit: [`1f47168b4cae16e0fa840561ba9c764895d0a761`](https://github.com/NixOS/nixpkgs/commit/1f47168b4cae16e0fa840561ba9c764895d0a761) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1f47168b4cae16e0fa840561ba9c764895d0a761..pull/543002/head))
Merge: [`43e831640a075c4bf09c11ca1a73524d0b187bef`](https://github.com/NixOS/nixpkgs/commit/43e831640a075c4bf09c11ca1a73524d0b187bef)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41135647640/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n26wnzyqp1cfbgy67w321smx1jzds6kb-python3.13-jianpu-ly-1.891-dist \
  /nix/store/2dcq55mxjg9paby2mvm1n7icclgnrpm8-python3.13-jianpu-ly-1.891 \
  /nix/store/41ldvlgas20hxsqmmsy5acmyqizpg3iw-python3.14-jianpu-ly-1.891 \
  /nix/store/fbjray1s756c03cgg8nnzn8ab8yh2vsh-python3.14-jianpu-ly-1.891-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y8j1jglj38vi2ryshyyg72nasgchwzxs-python3.13-jianpu-ly-1.891-dist \
  /nix/store/qrqgngc1j66sp83rzs15w0p24hrai83w-python3.14-jianpu-ly-1.891-dist \
  /nix/store/i74nv4swsklvl4mgvdchx77iv76f1z1v-python3.13-jianpu-ly-1.891 \
  /nix/store/jbi4c48c77zlzz8hzy6j347as7bq2yyr-python3.14-jianpu-ly-1.891
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/00nx3pfb32my9az6nrlqb96m3d0fd064-python3.13-jianpu-ly-1.891-dist \
  /nix/store/607maidd7akq6qdlk20yb42c2xhrnq29-python3.14-jianpu-ly-1.891-dist \
  /nix/store/50gysydfn06bm13wjbf38zllj0yawpsd-python3.13-jianpu-ly-1.891 \
  /nix/store/k9xm3zjxdcnd433fivn16b0i6azggj0f-python3.14-jianpu-ly-1.891
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.jianpu-ly
- python314Packages.jianpu-ly

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.jianpu-ly
- python314Packages.jianpu-ly

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.jianpu-ly
- python314Packages.jianpu-ly
