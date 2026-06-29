From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazysql: 0.5.4 -> 0.5.5
Date: Mon, 29 Jun 2026 23:45:20 +0000
Message-ID: <536840.c4838549118@nixpkgs.nixlore.dev>
In-Reply-To: <536840@nixpkgs.nixlore.dev>
References: <536840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536840#issuecomment-4838549118
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0a7f1f5`](https://github.com/Defelo/nixpkgs-review-gha/commit/0a7f1f518b85e767ddcd17d7a21a5178335ec954))

Command: `nixpkgs-review pr 536840`
Commit: [`70f9698033525f1d2a210bae7c9c89bd802f8c40`](https://github.com/NixOS/nixpkgs/commit/70f9698033525f1d2a210bae7c9c89bd802f8c40) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/70f9698033525f1d2a210bae7c9c89bd802f8c40..pull/536840/head))
Merge: [`1ad32d18f1ca0e1d74f1e9a2151e2afdadfb2e75`](https://github.com/NixOS/nixpkgs/commit/1ad32d18f1ca0e1d74f1e9a2151e2afdadfb2e75)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28409826138/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/r2bpgib4vhhl0l938n0s5wwrglh82lni-lazysql-0.5.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/hvdvfrm6grbd334aya5hbsm5acbzi1gn-lazysql-0.5.5
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- lazysql

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- lazysql

---
### `x86_64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- lazysql

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- lazysql
