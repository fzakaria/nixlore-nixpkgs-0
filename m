From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babeld: 1.13.1 -> 1.14
Date: Mon, 22 Jun 2026 01:05:27 +0000
Message-ID: <534092.c4763894414@nixpkgs.nixlore.dev>
In-Reply-To: <534092@nixpkgs.nixlore.dev>
References: <534092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534092#issuecomment-4763894414
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 534092`
Commit: [`42ba44ef064922b598acb142236fba360a216ae5`](https://github.com/NixOS/nixpkgs/commit/42ba44ef064922b598acb142236fba360a216ae5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/42ba44ef064922b598acb142236fba360a216ae5..pull/534092/head))
Merge: [`e47fd856c399ad4b10da965e6deb55a7877d4273`](https://github.com/NixOS/nixpkgs/commit/e47fd856c399ad4b10da965e6deb55a7877d4273)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27923060989/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/xb73cv99frzi5q4c1jq3qxsikcadd192-babeld-1.14 \
  /nix/store/0g0m3p5dbr8dry9qpbsbs2xxpq4v412l-babeld-1.14-man
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/pcnfgp8yn0cbqhj3wzfayyswnw373xpm-babeld-1.14 \
  /nix/store/8x5i9b4qygw6siib4grl1dqnsv4h6n6h-babeld-1.14-man
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/xp9hs930rwxiv69g1a4sj7lcsjfmr973-babeld-1.14-man \
  /nix/store/f106m8ficf6jqwichcpabpwv63pndzl7-babeld-1.14
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/9vc4ypdimrjxs1kbayqr903pizya7k4d-babeld-1.14 \
  /nix/store/9nlliz5cgjrxz3al0hv6rs4hcqd3yhyl-babeld-1.14-man
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- babeld

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- babeld

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- babeld

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- babeld
