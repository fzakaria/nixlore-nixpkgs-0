From: "Amronos" <Amronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gz-cmake: 4.2.0 -> 5.0.0, gz-utils: 3.1.1 -> 4.0.0
Date: Sat, 27 Dec 2025 16:54:12 +0000
Message-ID: <467775.c3694092254@nixpkgs.nixlore.dev>
In-Reply-To: <467775@nixpkgs.nixlore.dev>
References: <467775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467775#issuecomment-3694092254
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467775`
Commit: [`8d747b5e8d043b55ba4baf903b316bfd6b49b75a`](https://github.com/NixOS/nixpkgs/commit/8d747b5e8d043b55ba4baf903b316bfd6b49b75a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8d747b5e8d043b55ba4baf903b316bfd6b49b75a..pull/467775/head))
Merge: [`0d2b368bbc8f9fb6524ac5344162ecfbf2a49b74`](https://github.com/NixOS/nixpkgs/commit/0d2b368bbc8f9fb6524ac5344162ecfbf2a49b74)

Logs: https://github.com/Amronos/nixpkgs-review-gha/actions/runs/20541715918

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
  /nix/store/ik0f4qg4nw7xfppc8fbxbb5kn6iv304r-gz-utils-4.0.0 \
  /nix/store/yvljb68hnb6llzg1gq0sv50nnl1fmq2f-gz-utils-4.0.0-doc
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
  /nix/store/ycr25iw3qlpp0bn7fmq2drc1z524sj4m-gz-utils-4.0.0 \
  /nix/store/36qbxvx9mc9vpwwprp1glwggi0vrnp78-gz-utils-4.0.0-doc
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- gz-cmake
- gz-utils
- gz-utils.doc

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- gz-cmake
- gz-utils
- gz-utils.doc
