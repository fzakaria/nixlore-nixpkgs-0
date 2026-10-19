From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nng: 1.12.4 -> 2.1.0
Date: Mon, 19 Oct 2026 11:20:30 +0000
Message-ID: <575729.c6266005187@nixpkgs.nixlore.dev>
In-Reply-To: <575729@nixpkgs.nixlore.dev>
References: <575729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575729#issuecomment-6266005187
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575729`
Commit: [`77f1e72a17ab7c7ec62a1089d6106ee55f37b1c1`](https://github.com/NixOS/nixpkgs/commit/77f1e72a17ab7c7ec62a1089d6106ee55f37b1c1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/77f1e72a17ab7c7ec62a1089d6106ee55f37b1c1..pull/575729/head))
Merge: [`432ffd55097d60df4d03ba39b1503adb092cc4f5`](https://github.com/NixOS/nixpkgs/commit/432ffd55097d60df4d03ba39b1503adb092cc4f5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39241531504/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/adgpjm4jhvpw3y786c1gdwy28r4y38l4-nng-2.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2pb8rzbrzwswilww5dmbck9dczllspqp-nng-2.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ccpaiyhni5hag854gf51n07i9ylwhjh9-nng-2.0.0
```
---
### `x86_64-linux`

  :x: 26 packages failed to build:

- interactive-html-bom
- interactive-html-bom-inti-cmnb
- kibot
- kicad
- kicad-small
- kicad-testing
- kicad-testing-small
- kicad-unstable
- kicad-unstable-small
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- atopile
- padne
- python313Packages.kiauto
- python313Packages.kicad
- python313Packages.kicadcliwrapper
- python313Packages.padne
- python314Packages.atopile
- python314Packages.kiauto
- python314Packages.kicad
- python314Packages.kicadcliwrapper
- python314Packages.padne
- satdump
- python313Packages.atopile
- jasp-desktop

  :white_check_mark: 1 package built:

- nng

---
### `aarch64-linux`

  :x: 26 packages failed to build:

- interactive-html-bom
- interactive-html-bom-inti-cmnb
- kibot
- kicad
- kicad-small
- kicad-testing
- kicad-testing-small
- kicad-unstable
- kicad-unstable-small
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- atopile
- padne
- python313Packages.kiauto
- python313Packages.kicad
- python313Packages.kicadcliwrapper
- python313Packages.padne
- python314Packages.atopile
- python314Packages.kiauto
- python314Packages.kicad
- python314Packages.kicadcliwrapper
- python314Packages.padne
- satdump
- python313Packages.atopile
- jasp-desktop

  :white_check_mark: 1 package built:

- nng

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nng
