From: "Amronos" <Amronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-cmake: init at 0.2.29
Date: Sat, 03 Jan 2026 05:11:53 +0000
Message-ID: <465626.c3706752462@nixpkgs.nixlore.dev>
In-Reply-To: <465626@nixpkgs.nixlore.dev>
References: <465626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465626#issuecomment-3706752462
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 465626`
Commit: [`dfe913d12901335c29a8cba7b11050b6a706f11f`](https://github.com/NixOS/nixpkgs/commit/dfe913d12901335c29a8cba7b11050b6a706f11f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dfe913d12901335c29a8cba7b11050b6a706f11f..pull/465626/head))
Merge: [`42e448b893767d52ed82e02d1254af5d468777c3`](https://github.com/NixOS/nixpkgs/commit/42e448b893767d52ed82e02d1254af5d468777c3)

Logs: https://github.com/Amronos/nixpkgs-review-gha/actions/runs/20672540955

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465626-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/16qa96y44bvwgflhyf5ca41pab34dg2h-python3.13-colcon-cmake-0.2.29 \
  /nix/store/srwlynymhis9qvp7fi6i9kh9jy6nmbrg-python3.13-colcon-cmake-0.2.29-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465626-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/fl24ywjagygjhl2fpinp01afk5q051ba-python3.13-colcon-cmake-0.2.29 \
  /nix/store/m2p1fhsdaads22zlgsv2z8ylazkaiiwd-python3.13-colcon-cmake-0.2.29-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465626-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/2ghnqzyjl93qanhimlg1fgwp1q21g0cy-python3.13-colcon-cmake-0.2.29 \
  /nix/store/kfsiijj5ispmyq83grwgsc1fv2pdbia3-python3.13-colcon-cmake-0.2.29-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465626-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/mjwm83wh9y18yqff4m18bycblqi8r6hh-python3.13-colcon-cmake-0.2.29 \
  /nix/store/xs2y6sv5w6fcawrk1ldq5zz3fqmvc1pn-python3.13-colcon-cmake-0.2.29-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.colcon-cmake
- python314Packages.colcon-cmake.dist

  :white_check_mark: 2 packages built:

- python313Packages.colcon-cmake
- python313Packages.colcon-cmake.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.colcon-cmake
- python314Packages.colcon-cmake.dist

  :white_check_mark: 2 packages built:

- python313Packages.colcon-cmake
- python313Packages.colcon-cmake.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python314Packages.colcon-cmake
- python314Packages.colcon-cmake.dist

  :white_check_mark: 2 packages built:

- python313Packages.colcon-cmake
- python313Packages.colcon-cmake.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python314Packages.colcon-cmake
- python314Packages.colcon-cmake.dist

  :white_check_mark: 2 packages built:

- python313Packages.colcon-cmake
- python313Packages.colcon-cmake.dist
