From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syswatch: 0.7.7 -> 0.8.0
Date: Tue, 11 Aug 2026 14:34:04 +0000
Message-ID: <551488.c5254581313@nixpkgs.nixlore.dev>
In-Reply-To: <551488@nixpkgs.nixlore.dev>
References: <551488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551488#issuecomment-5254581313
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 551488`
Commit: [`fd0ea88ec0151ed8645d6394c1916979b0a564b4`](https://github.com/NixOS/nixpkgs/commit/fd0ea88ec0151ed8645d6394c1916979b0a564b4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fd0ea88ec0151ed8645d6394c1916979b0a564b4..pull/551488/head))
Merge: [`30f261917aec3350b5b33d78bbb1a76b2ea5a88c`](https://github.com/NixOS/nixpkgs/commit/30f261917aec3350b5b33d78bbb1a76b2ea5a88c)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/31501165865/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/5bw5grxsfsx9dn9lf1gz35zkv3j4m49p-syswatch-0.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/gpqb4i2mbicppgmx3pacp6kbfjxvhmm6-syswatch-0.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/88nvi8d4yrn6dyrq0acd5rh2kqbpxsbp-syswatch-0.8.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- syswatch

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- syswatch

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- syswatch
