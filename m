From: "Amronos" <Amronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.colcon-cmake: init at 0.2.29
Date: Tue, 17 Feb 2026 11:03:26 +0000
Message-ID: <465626.c3913990823@nixpkgs.nixlore.dev>
In-Reply-To: <465626@nixpkgs.nixlore.dev>
References: <465626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465626#issuecomment-3913990823
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 465626`
Commit: [`cd0d669397a67a44f9d6019e65ec6047f38368a3`](https://github.com/NixOS/nixpkgs/commit/cd0d669397a67a44f9d6019e65ec6047f38368a3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cd0d669397a67a44f9d6019e65ec6047f38368a3..pull/465626/head))
Merge: [`371b2f5544e7bb7659c18bf15e4805c38078e6af`](https://github.com/NixOS/nixpkgs/commit/371b2f5544e7bb7659c18bf15e4805c38078e6af)

Logs: https://github.com/Amronos/nixpkgs-review-gha/actions/runs/22095800032

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465626-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/ljhgdcjnc4zpmh2ai3whky9m0c3pn7hi-python3.13-colcon-cmake-0.2.29 \
  /nix/store/kxsvj227il80rdli7i3pnz1r65jjpdkc-python3.13-colcon-cmake-0.2.29-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465626-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/3p1gdzyr6yx1nrg59bagfwmcxygb8f57-python3.13-colcon-cmake-0.2.29 \
  /nix/store/x4p4ah6gagr5b2bs3mzx4rqgd1xw5z4i-python3.13-colcon-cmake-0.2.29-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465626-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/rjsmw6lhqrz8cx093zqhrrp87g97pwhp-python3.13-colcon-cmake-0.2.29 \
  /nix/store/x7kavki5zbaai7v5m64hxi9cd8if35c7-python3.13-colcon-cmake-0.2.29-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465626-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/gciah4f4yzlc2viyk692wiqnxyqkln6s-python3.13-colcon-cmake-0.2.29 \
  /nix/store/ywk1pw8nb13jn4mqbns772vsdwl4gyx9-python3.13-colcon-cmake-0.2.29-dist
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
