From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waymore: 6.5 -> 8.9
Date: Mon, 15 Jun 2026 00:16:18 +0000
Message-ID: <531811.c4703545702@nixpkgs.nixlore.dev>
In-Reply-To: <531811@nixpkgs.nixlore.dev>
References: <531811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531811#issuecomment-4703545702
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531811`
Commit: [`ae8aedc9b89b4abc48ba4fd1071361d11f061f14`](https://github.com/NixOS/nixpkgs/commit/ae8aedc9b89b4abc48ba4fd1071361d11f061f14) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ae8aedc9b89b4abc48ba4fd1071361d11f061f14..pull/531811/head))
Merge: [`fa3c3c052b369b3909683cd77f58719f8aecaf9f`](https://github.com/NixOS/nixpkgs/commit/fa3c3c052b369b3909683cd77f58719f8aecaf9f)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27516338934/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/fspf669ikr870lwyxy3nv2s5bn1nxkly-waymore-8.9-dist \
  /nix/store/lhbrbjyq5lvwhslxpi0j3g7zjv506bz9-waymore-8.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ncdsp8wm928sx3d5gkjc14709qyymxhb-waymore-8.9 \
  /nix/store/8q9j2p2bqrp4m0i6lsy4ir9flib30f73-waymore-8.9-dist
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/n439710y7hzpszij9p1f07y07ib3hp5q-waymore-8.9 \
  /nix/store/vvjxfhqh911wki23z72bivzvkpayzadi-waymore-8.9-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/v5qgj5jy2wnywvyypz1rbn5imfxmk75a-waymore-8.9-dist \
  /nix/store/2rlagvwxhmln37r4m3xwypq87gzk9fqi-waymore-8.9
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- waymore

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- waymore

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- waymore

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- waymore
