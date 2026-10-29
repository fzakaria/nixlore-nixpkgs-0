From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5_2: init at 2.2.0
Date: Thu, 29 Oct 2026 08:12:03 +0000
Message-ID: <482818.c6491477852@nixpkgs.nixlore.dev>
In-Reply-To: <482818@nixpkgs.nixlore.dev>
References: <482818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482818#issuecomment-6491477852
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 482818 --skip-package qgis --skip-package qgis-ltr`
Commit: [`420fe5fc6773955acec4b23402ea5dfff76e52d8`](https://github.com/NixOS/nixpkgs/commit/420fe5fc6773955acec4b23402ea5dfff76e52d8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/420fe5fc6773955acec4b23402ea5dfff76e52d8..pull/482818/head))
Merge: [`e05203b032fadcfc70fecadcefc1b97d91ac1097`](https://github.com/NixOS/nixpkgs/commit/e05203b032fadcfc70fecadcefc1b97d91ac1097)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/40839027535/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/kxq4mg92la5jc2i6488r6jxmspqsx346-hdf5-cpp-2.2.0-dev \
  /nix/store/ckv5wfsfx101fpw0ai24zldgsi7k9xmm-hdf5-cpp-2.2.0 \
  /nix/store/3qmvcdmpppwhmzy32fy8j4qbzr061ljb-hdf5-cpp-2.2.0-bin
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/f4rhp7hia6z0hdxng1lypb2ggjqdk3yh-hdf5-cpp-2.2.0 \
  /nix/store/1krrn1w254qjvramif50b911qz4ambsm-hdf5-cpp-2.2.0-dev \
  /nix/store/djyx1brmcf6scvmd0614fvz7kx5zsxl1-hdf5-cpp-2.2.0-bin
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/mv0b7iijykiwimbyrngy4fpxg302khzr-hdf5-cpp-2.2.0-bin \
  /nix/store/wxj7w20imi1y85i5sg7kxai2dr03r8zk-hdf5-cpp-2.2.0 \
  /nix/store/1dfwi74fg85ccnadl1svkn35gbkr6lls-hdf5-cpp-2.2.0-dev
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hdf5_2

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hdf5_2

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- hdf5_2
