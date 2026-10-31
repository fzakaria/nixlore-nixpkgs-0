From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nng: 1.12.4 -> 2.1.0
Date: Sat, 31 Oct 2026 20:27:16 +0000
Message-ID: <575729.c6548721184@nixpkgs.nixlore.dev>
In-Reply-To: <575729@nixpkgs.nixlore.dev>
References: <575729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575729#issuecomment-6548721184
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 575729`
Commit: [`70bb4b1c694c43c2c24b9ba95402ba589d6de34e`](https://github.com/NixOS/nixpkgs/commit/70bb4b1c694c43c2c24b9ba95402ba589d6de34e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/70bb4b1c694c43c2c24b9ba95402ba589d6de34e..pull/575729/head))
Merge: [`84da33aca239b9dc81d4e1e27da7aa4318e7e116`](https://github.com/NixOS/nixpkgs/commit/84da33aca239b9dc81d4e1e27da7aa4318e7e116)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41237979190/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wlr1im4lv1wr763bc7zf7bc3z7bvar0y-nng-2.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k7pxnbgb72kx0p4h6z0p0hhd30cmr8w5-nng-2.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/flz6r4hqyrll8rhmhdmji7rcqysvyq4r-nng-2.1.0
```
---
### `x86_64-linux`

  :x: 22 packages failed to build:

- interactive-html-bom-inti-cmnb
- kibot
- kicad
- kicad-testing
- kicad-testing-small
- kicad-unstable
- kicad-unstable-small
- interactive-html-bom
- kicad-small
- kicadAddons.kikit-library
- kicadAddons.kikit
- kikit
- padne
- python313Packages.kicad
- python313Packages.kiauto
- python314Packages.kiauto
- python314Packages.kicad
- python314Packages.kicadcliwrapper
- python313Packages.kicadcliwrapper
- satdump
- python314Packages.padne
- python313Packages.padne

  :white_check_mark: 1 package built:

- nng

---
### `aarch64-linux`

  :x: 22 packages failed to build:

- interactive-html-bom
- interactive-html-bom-inti-cmnb
- kicad-small
- kicad
- kicad-testing-small
- kicad-unstable
- kicad-unstable-small
- kibot
- kicad-testing
- kicadAddons.kikit-library
- kikit
- kicadAddons.kikit
- python313Packages.kicad
- python313Packages.kiauto
- python313Packages.kicadcliwrapper
- python314Packages.kiauto
- python314Packages.kicad
- python314Packages.kicadcliwrapper
- python313Packages.padne
- satdump
- python314Packages.padne
- padne

  :white_check_mark: 1 package built:

- nng

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nng
