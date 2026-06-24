From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mealie: 3.19.2 -> 3.20.0
Date: Wed, 24 Jun 2026 16:17:11 +0000
Message-ID: <534972.c4791388424@nixpkgs.nixlore.dev>
In-Reply-To: <534972@nixpkgs.nixlore.dev>
References: <534972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534972#issuecomment-4791388424
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 534972`
Commit: [`9c4efcc98769eef1c6756995591b91760e4d23ad`](https://github.com/NixOS/nixpkgs/commit/9c4efcc98769eef1c6756995591b91760e4d23ad) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9c4efcc98769eef1c6756995591b91760e4d23ad..pull/534972/head))
Merge: [`af38654ce7150c26f9be091f7b808c7b3555177e`](https://github.com/NixOS/nixpkgs/commit/af38654ce7150c26f9be091f7b808c7b3555177e)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28111119995/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ks5jw343bb1dl9vwzaw6131avhm4n2v4-mealie-3.20.0-dist \
  /nix/store/4jmhmjk8x0q7fm1szjjrv2hx04x1c1n7-mealie-3.20.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/zjlp0n7hjcx3ip7m38v8pirhki4388wf-mealie-3.20.0 \
  /nix/store/yxi2hm63wgi603lk0a7ms3ar7lrcykp7-mealie-3.20.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/22k5nx706drfmv5nqfrniq66q8xa6d9n-mealie-3.20.0-dist \
  /nix/store/yy3qqa7mcp73cqnkaxkdxkdjsingghf8-mealie-3.20.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- mealie

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- mealie

---
### `x86_64-darwin` (sandbox = relaxed)
:x: 1 package still failing to build (also failed on master):

- mealie

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- mealie
