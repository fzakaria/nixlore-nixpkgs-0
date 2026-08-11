From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exploitdb: 2026-07-09 -> 2026-08-11
Date: Tue, 11 Aug 2026 13:15:22 +0000
Message-ID: <551486.c5253664186@nixpkgs.nixlore.dev>
In-Reply-To: <551486@nixpkgs.nixlore.dev>
References: <551486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551486#issuecomment-5253664186
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 551486`
Commit: [`5fdcfa352adb2c65f6c19278a07abce6a9721c6e`](https://github.com/NixOS/nixpkgs/commit/5fdcfa352adb2c65f6c19278a07abce6a9721c6e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5fdcfa352adb2c65f6c19278a07abce6a9721c6e..pull/551486/head))
Merge: [`9ff15c9f9413b2fe5442c6227daa7c65e7106737`](https://github.com/NixOS/nixpkgs/commit/9ff15c9f9413b2fe5442c6227daa7c65e7106737)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/31494605059/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/yvh8vxmd2i21xvminhb9v2k22yfgpp03-exploitdb-2026-08-11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/iymd78ycy7a9ajsjdjsy0kz07l0rv6k7-exploitdb-2026-08-11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/aq51im5im28xgfqkz7gl7zbyjj3mb744-exploitdb-2026-08-11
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
