From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libetpan: 1.10 -> 1.10.1
Date: Mon, 15 Jun 2026 05:52:51 +0000
Message-ID: <531883.c4704957815@nixpkgs.nixlore.dev>
In-Reply-To: <531883@nixpkgs.nixlore.dev>
References: <531883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531883#issuecomment-4704957815
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531883`
Commit: [`7ecbcdbc955c65bebcfd6bd187d0f75840ed5493`](https://github.com/NixOS/nixpkgs/commit/7ecbcdbc955c65bebcfd6bd187d0f75840ed5493) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7ecbcdbc955c65bebcfd6bd187d0f75840ed5493..pull/531883/head))
Merge: [`31cddb027e44e29d7bc3748effece422cef365f5`](https://github.com/NixOS/nixpkgs/commit/31cddb027e44e29d7bc3748effece422cef365f5)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27526174690/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/2w7vd23gfgrhkr8jl5x426x3z8p4bqvp-libetpan-1.10.1 \
  /nix/store/ix30lywbbpg80cc26sq83zc7l0ixjmn0-claws-mail-4.4.0-dev \
  /nix/store/hqwhbpm5330fm60m4a9a5k4vsbqgrmzq-libetpan-1.10.1-dev \
  /nix/store/ahp4jiijcgcwn700hdg7lv43k23dbz6f-claws-mail-4.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/nwbp3v23snn72ya8szsi7pn5g6j5k6qg-libetpan-1.10.1-dev \
  /nix/store/hj8rz3qsg12mx90hh9flhwq4lvdic3yk-claws-mail-4.4.0 \
  /nix/store/vdp00cwiv09rnk0cj9hii7n0mlp9x5lk-claws-mail-4.4.0-dev \
  /nix/store/9m6kz63vmf5cc0awfgg7gx6cznmkyicy-libetpan-1.10.1
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/crw7gzzzam9r5ic33c4kf535glrlk3iw-libetpan-1.10.1 \
  /nix/store/2afvy0azdjvpn52gd3yfam344sdq4n4m-libetpan-1.10.1-dev
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/am37irqkmib3yqyynpy8wd95vdz01mjd-libetpan-1.10.1 \
  /nix/store/f5dz73z5zcp3xj1cyahcwbahixymamii-libetpan-1.10.1-dev
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- claws-mail
- libetpan

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- claws-mail
- libetpan

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- libetpan

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- libetpan
