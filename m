From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tboot: 1.11.10 -> 1.12.2
Date: Sat, 14 Nov 2026 20:29:35 +0000
Message-ID: <588302.c6883756737@nixpkgs.nixlore.dev>
In-Reply-To: <588302@nixpkgs.nixlore.dev>
References: <588302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588302#issuecomment-6883756737
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`56d60b8`](https://github.com/Defelo/nixpkgs-review-gha/commit/56d60b811158e3222c0a234ea84bc671fe3ad56c))

Command: `nixpkgs-review pr 588302 --tests`
Commit: [`1128a800d00de3b7328a75d64bc8962011d7ce13`](https://github.com/NixOS/nixpkgs/commit/1128a800d00de3b7328a75d64bc8962011d7ce13) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1128a800d00de3b7328a75d64bc8962011d7ce13..pull/588302/head))
Merge: [`20355cd0b5bc7be2d5204511acf7c5778e3274bc`](https://github.com/NixOS/nixpkgs/commit/20355cd0b5bc7be2d5204511acf7c5778e3274bc)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/43637412405/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/iaizxbwyw5yr4yxsyam0cdny6m5hmv5h-tboot-1.12.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- tboot

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
