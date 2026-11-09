From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] josm: 19613 -> 19678
Date: Mon, 09 Nov 2026 20:42:29 +0000
Message-ID: <585678.c6750952203@nixpkgs.nixlore.dev>
In-Reply-To: <585678@nixpkgs.nixlore.dev>
References: <585678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585678#issuecomment-6750952203
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 585678`
Commit: [`d84db11942b12274f96675a5ae541c2d9aff3027`](https://github.com/NixOS/nixpkgs/commit/d84db11942b12274f96675a5ae541c2d9aff3027) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d84db11942b12274f96675a5ae541c2d9aff3027..pull/585678/head))
Merge: [`923950a8e1e2084013e5520b65d9759518fa8386`](https://github.com/NixOS/nixpkgs/commit/923950a8e1e2084013e5520b65d9759518fa8386)

Triggered by @VlaDexa (52157081)
Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/42694617162/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/zn1z60nif6h5j9m9sfyf42rmp8dbm1ww-josm-19678
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/x5lm0dvjchjcyi7xgs21nwby5s8pwij0-josm-19678
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/b1r11vxdg99d4xf672ln537s8fmls3rz-josm-19678
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/5mp6shrrzhzrgy8gf4vl9jjv23z4kfa9-josm-19678
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- josm

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- josm

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- josm

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- josm
