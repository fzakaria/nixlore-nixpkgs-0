From: "Amronos" <Amronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-cmake: 4.2.0 -> 5.0.0, gz-utils: 3.1.1 -> 4.0.0
Date: Sat, 06 Dec 2025 09:17:58 +0000
Message-ID: <467775.c3619798648@nixpkgs.nixlore.dev>
In-Reply-To: <467775@nixpkgs.nixlore.dev>
References: <467775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467775#issuecomment-3619798648
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467775`
Commit: [`77029c34fc968d706da93e74a232fc0f05ab7e54`](https://github.com/NixOS/nixpkgs/commit/77029c34fc968d706da93e74a232fc0f05ab7e54) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/77029c34fc968d706da93e74a232fc0f05ab7e54..pull/467775/head))
Merge: [`35ed0c3790755576f297b5d2e54ba7d57610c114`](https://github.com/NixOS/nixpkgs/commit/35ed0c3790755576f297b5d2e54ba7d57610c114)

Logs: https://github.com/Amronos/nixpkgs-review-gha/actions/runs/19986370860

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467775-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/k91smy7jp3rqh2va9mm6a7wycsf4pnd6-gz-cmake-5.0.0 \
  /nix/store/ifpack59wlx3xj7951ykjsmhhzcnvm04-gz-cmake-4.2.0 \
  /nix/store/3l4cy0xhq16picqh5h4n5i4pif61hwdl-gz-utils-4.0.0 \
  /nix/store/yjq53cbnjk3fw7hxgha4xs38hrl3ic80-gz-utils-4.0.0-doc
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467775-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/4fhi90s636mgcnlh5sxahlc72fvxvcfl-gz-cmake-5.0.0 \
  /nix/store/rvrg581lq8ihds3vp4k6w07gf66wa6i5-gz-cmake-4.2.0 \
  /nix/store/63fdfbmil1ndig04x5cxvifigkh15y36-gz-utils-4.0.0 \
  /nix/store/xg139pbn6qbdc4asa8mifqirm3ma0bqs-gz-utils-4.0.0-doc
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- gz-cmake
- gz-cmake4
- gz-utils
- gz-utils.doc

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- gz-cmake
- gz-cmake4
- gz-utils
- gz-utils.doc

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
