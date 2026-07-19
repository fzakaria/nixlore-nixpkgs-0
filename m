From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtz: 0.7.1 -> 0.10.0
Date: Sun, 19 Jul 2026 14:30:21 +0000
Message-ID: <543511.c5016093799@nixpkgs.nixlore.dev>
In-Reply-To: <543511@nixpkgs.nixlore.dev>
References: <543511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543511#issuecomment-5016093799
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`25f82fc`](https://github.com/Defelo/nixpkgs-review-gha/commit/25f82fc95ba922d5f59e31796567a510b87d7682))

Command: `nixpkgs-review pr 543511`
Commit: [`1b804cc3666622339f9c2f75d851af16b0b39669`](https://github.com/NixOS/nixpkgs/commit/1b804cc3666622339f9c2f75d851af16b0b39669) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1b804cc3666622339f9c2f75d851af16b0b39669..pull/543511/head))
Merge: [`84517ec042265b3baba2e9dc9636de5b0b08b549`](https://github.com/NixOS/nixpkgs/commit/84517ec042265b3baba2e9dc9636de5b0b08b549)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/29690486368/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/2vyx83icskk2dzmbhn3mj33npysa5w79-rtz-0.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/q2ir7ba09iwcb1gcd04nzza4wrpdb2b9-rtz-0.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/pa5c8nfpy6msrh2ynfvxkq295mf07fyq-rtz-0.8.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- rtz

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- rtz

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- rtz
