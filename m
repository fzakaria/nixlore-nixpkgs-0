From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncyomi: 1.1.7 -> 1.1.8
Date: Sun, 21 Jun 2026 06:10:54 +0000
Message-ID: <533804.c4761096025@nixpkgs.nixlore.dev>
In-Reply-To: <533804@nixpkgs.nixlore.dev>
References: <533804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533804#issuecomment-4761096025
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533804`
Commit: [`03fb957e04d4f964138539c6265831f31ae0efe7`](https://github.com/NixOS/nixpkgs/commit/03fb957e04d4f964138539c6265831f31ae0efe7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/03fb957e04d4f964138539c6265831f31ae0efe7..pull/533804/head))
Merge: [`c3839ff093f7af4c034edc47209dfad91732febf`](https://github.com/NixOS/nixpkgs/commit/c3839ff093f7af4c034edc47209dfad91732febf)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27895370015/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/w6yrvciqv5vjmv9b1p916xd7kmx61r7s-syncyomi-1.1.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/34cbndpmfhs00wkcnm4k0cy914xjwxj0-syncyomi-1.1.8
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/rry7b7c17gzgry8m7gx9dib1sbwxqxry-syncyomi-1.1.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/4isn1izwjyc81acq1vbi32q98xsaz5ay-syncyomi-1.1.8
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- syncyomi

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- syncyomi

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- syncyomi

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- syncyomi
