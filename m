From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgrok: 1.5.0 -> 1.7.0
Date: Mon, 22 Jun 2026 06:32:12 +0000
Message-ID: <534156.c4765539775@nixpkgs.nixlore.dev>
In-Reply-To: <534156@nixpkgs.nixlore.dev>
References: <534156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534156#issuecomment-4765539775
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 534156`
Commit: [`ad97c22f57c97a9e86f9ce608e0dac25e0ed7dc2`](https://github.com/NixOS/nixpkgs/commit/ad97c22f57c97a9e86f9ce608e0dac25e0ed7dc2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ad97c22f57c97a9e86f9ce608e0dac25e0ed7dc2..pull/534156/head))
Merge: [`4825f97fc58a5efa5c72e3b19b9dfc03f95fcd37`](https://github.com/NixOS/nixpkgs/commit/4825f97fc58a5efa5c72e3b19b9dfc03f95fcd37)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/27933651952

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-534156-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/7x2q5s7lhrm80y6vxxly3l8bgf2amad1-pgrok-1.7.0 \
  /nix/store/fihmnsxw1nfvv73is60if50rk9x88qi9-pgrok-1.7.0-server
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-534156-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/f9bsllh96hn14hd32n0n845z1dzbjvai-pgrok-1.7.0 \
  /nix/store/m2h4dag9vdqp6n5spagi8nacl1r72b96-pgrok-1.7.0-server
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-534156-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/qnfbd7b2m32ycv69i80ghlnmag89xwkq-pgrok-1.7.0 \
  /nix/store/pnchrgm1zypgcvhwaqby7my54jsn06pv-pgrok-1.7.0-server
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-534156-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/qm26mbszn7c4ca031vci88c0884lxzf9-pgrok-1.7.0 \
  /nix/store/nzbi13kdz8g945ks3d4fn0vjpiyynlna-pgrok-1.7.0-server
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pgrok

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pgrok

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- pgrok

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- pgrok
