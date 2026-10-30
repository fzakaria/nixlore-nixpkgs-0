From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-sat: 1.9.dev15 -> 1.9.dev17
Date: Fri, 30 Oct 2026 09:04:07 +0000
Message-ID: <579590.c6519063389@nixpkgs.nixlore.dev>
In-Reply-To: <579590@nixpkgs.nixlore.dev>
References: <579590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579590#issuecomment-6519063389
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579590`
Commit: [`3678db61e34657bb1c9c175616ad74152c1571a9`](https://github.com/NixOS/nixpkgs/commit/3678db61e34657bb1c9c175616ad74152c1571a9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3678db61e34657bb1c9c175616ad74152c1571a9..pull/579590/head))
Merge: [`f733ac0a1d5690d9ee9da8f14e605fc1e453459e`](https://github.com/NixOS/nixpkgs/commit/f733ac0a1d5690d9ee9da8f14e605fc1e453459e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41028705472/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bvr9885ns0b043c6gc8c9rk34yc41s5f-python3.13-python-sat-1.9.dev17 \
  /nix/store/6y203skli3i0snsi7gsnyri6mizdcq3i-python3.14-python-sat-1.9.dev17-dist \
  /nix/store/713pfnpjbp7cz5fxw57q2kz2d58h8079-python3.14-python-sat-1.9.dev17 \
  /nix/store/k8lf4g518nh2zn165md6fc7489nmgk3l-python3.13-python-sat-1.9.dev17-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lf5zhgc88fzy5h0w4nbrd2f8kfikcrnf-python3.13-python-sat-1.9.dev17-dist \
  /nix/store/lqyl6rhbys0mdzlxcjamf4mc5pbwjw7m-python3.13-python-sat-1.9.dev17 \
  /nix/store/n224ncal37fc4kcyv78vliw3nxl4wykh-python3.14-python-sat-1.9.dev17-dist \
  /nix/store/csghfs9hsc9d3i9xqz5sd0ibp0vdl8xs-python3.14-python-sat-1.9.dev17
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4qb61sbi6wh6r8dxza4g0mfx5m55yisw-python3.14-python-sat-1.9.dev17-dist \
  /nix/store/fb1r3w700j3k9adhvba3xd4nla6r1qkh-python3.14-python-sat-1.9.dev17 \
  /nix/store/ibx6yhzps5l0d37j627hfq06sml9lq6k-python3.13-python-sat-1.9.dev17-dist \
  /nix/store/i935hrk9ad91z2q86kxfj6yn3xdw2vlc-python3.13-python-sat-1.9.dev17
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- portmod

  :white_check_mark: 2 packages built:

- python313Packages.python-sat
- python314Packages.python-sat

---
### `aarch64-linux`

  :x: 1 package failed to build:

- portmod

  :white_check_mark: 2 packages built:

- python313Packages.python-sat
- python314Packages.python-sat

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.python-sat
- python314Packages.python-sat
