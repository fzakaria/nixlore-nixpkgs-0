From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ayugram-desktop: 6.7.8 -> 7.0.9
Date: Mon, 10 Aug 2026 03:35:45 +0000
Message-ID: <550776.c5235580652@nixpkgs.nixlore.dev>
In-Reply-To: <550776@nixpkgs.nixlore.dev>
References: <550776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550776#issuecomment-5235580652
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result for [#550776](https://github.com/NixOS/nixpkgs/pull/550776)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 550776`
Commit: [`87b3806bf5b3adefbf9b84f521efa03d77880d3e`](https://github.com/NixOS/nixpkgs/commit/87b3806bf5b3adefbf9b84f521efa03d77880d3e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/87b3806bf5b3adefbf9b84f521efa03d77880d3e..pull/550776/head))
Merge: [`56c9d7126cbd76be071761a5a0436dab915b234b`](https://github.com/NixOS/nixpkgs/commit/56c9d7126cbd76be071761a5a0436dab915b234b)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/31346430115/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/q3vc10zal2bhjpsks0h5px63jqjvndc5-ayugram-desktop-7.0.9 \
  /nix/store/22lnwivmzrr19pbpgggw9s87jyxl0z5p-config-nix-unit
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/3bqw0ybah4qhky13m53bhip8b0wqaqv0-config-nix-unit \
  /nix/store/ck4gr8ksq3ppr88m2x8a4hskcs9k7fdn-ayugram-desktop-7.0.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/g5445p508zkhns6x21743522965yv3lq-ayugram-desktop-7.0.9
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ayugram-desktop
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ayugram-desktop
- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- tests.config-nix-unit

  :white_check_mark: 1 package built:

- ayugram-desktop
