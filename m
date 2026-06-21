From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semantic-release: 25.0.2 -> 25.0.5
Date: Sun, 21 Jun 2026 11:55:43 +0000
Message-ID: <533886.c4761864653@nixpkgs.nixlore.dev>
In-Reply-To: <533886@nixpkgs.nixlore.dev>
References: <533886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533886#issuecomment-4761864653
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533886`
Commit: [`195e14bd80159e75a12c4194a52e322fb2443dd9`](https://github.com/NixOS/nixpkgs/commit/195e14bd80159e75a12c4194a52e322fb2443dd9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/195e14bd80159e75a12c4194a52e322fb2443dd9..pull/533886/head))
Merge: [`53c50823a8077034f564ae67b430611913950f92`](https://github.com/NixOS/nixpkgs/commit/53c50823a8077034f564ae67b430611913950f92)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27903320744/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/6f0n828hy700qljhvqj14bnhyqwmi1zy-semantic-release-25.0.5
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/lffrxlp45nsjzy88ddz59x3qlmbzd9xa-semantic-release-25.0.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/w4iarapi4qa0rdhyd6ivpf4yhhjvx2bc-semantic-release-25.0.5
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- semantic-release

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- semantic-release

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- semantic-release
