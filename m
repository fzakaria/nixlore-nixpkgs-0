From: "Amronos" <Amronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitbutler: 0.15.10 -> 0.18.8
Date: Mon, 12 Jan 2026 18:55:40 +0000
Message-ID: <473706.c3740026404@nixpkgs.nixlore.dev>
In-Reply-To: <473706@nixpkgs.nixlore.dev>
References: <473706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473706#issuecomment-3740026404
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473706`
Commit: [`5fc25e215225929bccf5e5ae032da9906a237228`](https://github.com/NixOS/nixpkgs/commit/5fc25e215225929bccf5e5ae032da9906a237228) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5fc25e215225929bccf5e5ae032da9906a237228..pull/473706/head))
Merge: [`13224b592d8f109ecbc04b04f104cb8bb6147ed6`](https://github.com/NixOS/nixpkgs/commit/13224b592d8f109ecbc04b04f104cb8bb6147ed6)

Logs: https://github.com/Amronos/nixpkgs-review-gha/actions/runs/20928063160

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473706-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/vxnkhvrhiylwnrp4gfkr11209n02vyhw-gitbutler-0.18.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473706-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/0wmrn94ir8h83ifqxq05q1ckvivgaqlg-gitbutler-0.18.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-473706-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/jpp14xg3cagqn4x3lk711mkfag8jr796-gitbutler-0.18.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-473706-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/d688nn7342caavpw1fm6xs6dvdxkzjxh-gitbutler-0.18.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gitbutler

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gitbutler

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gitbutler

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gitbutler
