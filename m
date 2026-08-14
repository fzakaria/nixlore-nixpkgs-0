From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2026-08-11 -> 2026-08-12
Date: Fri, 14 Aug 2026 07:31:37 +0000
Message-ID: <552564.c5290741620@nixpkgs.nixlore.dev>
In-Reply-To: <552564@nixpkgs.nixlore.dev>
References: <552564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552564#issuecomment-5290741620
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 552564`
Commit: [`5a0ab49a20622bb643be6356c16cec5df25f8b78`](https://github.com/NixOS/nixpkgs/commit/5a0ab49a20622bb643be6356c16cec5df25f8b78) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5a0ab49a20622bb643be6356c16cec5df25f8b78..pull/552564/head))
Merge: [`aff06bd4635db873140cba1c571dfbcada73cd5a`](https://github.com/NixOS/nixpkgs/commit/aff06bd4635db873140cba1c571dfbcada73cd5a)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/31779604092/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/fb2ar24pyl2cara1ir373525lzgn5hmy-exploitdb-2026-08-12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/mh0yrrlx2nfaiccms0iwngjs6nr5fkfd-exploitdb-2026-08-12
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/47hbi83v4c1c3yn506fxqrsab4av01sw-exploitdb-2026-08-12
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- exploitdb

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- exploitdb

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- exploitdb
