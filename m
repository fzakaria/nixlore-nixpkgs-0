From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] textlint: 15.2.1 -> 15.7.1
Date: Sun, 28 Jun 2026 13:39:26 +0000
Message-ID: <536286.c4826270484@nixpkgs.nixlore.dev>
In-Reply-To: <536286@nixpkgs.nixlore.dev>
References: <536286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536286#issuecomment-4826270484
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 536286`
Commit: [`411d0a0072a31e5e561dd76579672205942a274d`](https://github.com/NixOS/nixpkgs/commit/411d0a0072a31e5e561dd76579672205942a274d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/411d0a0072a31e5e561dd76579672205942a274d..pull/536286/head))
Merge: [`813d3365cd76821bde22a276def1c4790193f8ae`](https://github.com/NixOS/nixpkgs/commit/813d3365cd76821bde22a276def1c4790193f8ae)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28323431949/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/n8qw82jz05p6p4ws92j3nhi1vs65akdh-textlint-15.7.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/5bf12k5zf03dkgn6wbh9xs9rrcv7ndfr-textlint-15.7.1
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/1lgl2jblf1p55043k5xyzwi678r9125x-textlint-15.7.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/38aadr57milbgv0wkz8jkab7izikwkv5-textlint-15.7.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- textlint

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- textlint

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- textlint

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- textlint
