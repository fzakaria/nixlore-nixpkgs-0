From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] desync: 1.1.4 -> 1.1.5
Date: Wed, 11 Nov 2026 15:04:17 +0000
Message-ID: <575484.c6799347257@nixpkgs.nixlore.dev>
In-Reply-To: <575484@nixpkgs.nixlore.dev>
References: <575484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575484#issuecomment-6799347257
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`272fbe1`](https://github.com/Defelo/nixpkgs-review-gha/commit/272fbe1ae308c5076fed59d02e08627e9e6fd39f))

Command: `nixpkgs-review pr 575484`
Commit: [`d0db9126cfbf153e5533e26875436e0a08976f8d`](https://github.com/NixOS/nixpkgs/commit/d0db9126cfbf153e5533e26875436e0a08976f8d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d0db9126cfbf153e5533e26875436e0a08976f8d..pull/575484/head))
Merge: [`73197879dd614fb6ae5d65091e4fa4698766d5d1`](https://github.com/NixOS/nixpkgs/commit/73197879dd614fb6ae5d65091e4fa4698766d5d1)

Triggered by @matshch (2412121)
Logs: https://github.com/matshch/nixpkgs-review-gha/actions/runs/43043196701/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://matshch.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    matshch.cachix.org-1:5bIS/+S1FWKP7Sc4vX7t61w08MYwwJL4Wyw4HfRw6sU=
  ' \
  /nix/store/z5l5fcgalazbvrynv36hpl9asvrqz514-desync-1.1.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://matshch.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    matshch.cachix.org-1:5bIS/+S1FWKP7Sc4vX7t61w08MYwwJL4Wyw4HfRw6sU=
  ' \
  /nix/store/isb30kpc9snx712fp9d2vmyz3sjci1sy-desync-1.1.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://matshch.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    matshch.cachix.org-1:5bIS/+S1FWKP7Sc4vX7t61w08MYwwJL4Wyw4HfRw6sU=
  ' \
  /nix/store/f7mdi7si2lh1r9vrg4y77bn0f02pd6wq-desync-1.1.5
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- desync

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- desync

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- desync
