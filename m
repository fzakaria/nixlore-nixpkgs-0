From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] screenly-cli: 1.1.1 -> 1.2.0
Date: Sun, 14 Jun 2026 13:28:06 +0000
Message-ID: <531650.c4701893698@nixpkgs.nixlore.dev>
In-Reply-To: <531650@nixpkgs.nixlore.dev>
References: <531650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531650#issuecomment-4701893698
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531650`
Commit: [`7d3544fdcd3e126d12c761ecf0099b7475ee2423`](https://github.com/NixOS/nixpkgs/commit/7d3544fdcd3e126d12c761ecf0099b7475ee2423) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7d3544fdcd3e126d12c761ecf0099b7475ee2423..pull/531650/head))
Merge: [`024e4cddbae757642377fe95d780c29a7ca0a553`](https://github.com/NixOS/nixpkgs/commit/024e4cddbae757642377fe95d780c29a7ca0a553)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27499873860/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/38z55mr84l2phgm1v2wski7rch6kc7q6-screenly-cli-1.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/d8sfaxblkya78ib22s4p56x4bh8ndw47-screenly-cli-1.2.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- screenly-cli

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- screenly-cli

---
### `x86_64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- screenly-cli

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- screenly-cli
