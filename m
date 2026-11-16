From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] SDL2_gfx: 1.0.4 -> 1.1.0
Date: Mon, 16 Nov 2026 22:50:24 +0000
Message-ID: <588995.c6931756975@nixpkgs.nixlore.dev>
In-Reply-To: <588995@nixpkgs.nixlore.dev>
References: <588995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588995#issuecomment-6931756975
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588995`
Commit: [`8b63a7e73c0f3bb969970082d549eda657fd4479`](https://github.com/NixOS/nixpkgs/commit/8b63a7e73c0f3bb969970082d549eda657fd4479) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8b63a7e73c0f3bb969970082d549eda657fd4479..pull/588995/head))
Merge: [`66148dac104608247e678942eb4bde3370add225`](https://github.com/NixOS/nixpkgs/commit/66148dac104608247e678942eb4bde3370add225)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43971296282/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ry788vddxslg3axm9s77l830i2w66wx6-tennix-1.3.4 \
  /nix/store/vq1ff8wwpgf7qljhc446zrqdafxqasm2-mepo-1.3.4 \
  /nix/store/fd2bbcmf1axh77n65n6hcgzizncvaad3-freeciv-3.2.7 \
  /nix/store/6wpzj9kjm3cgdh8fw7b3x6ajxgrg6s8g-ultrastardx-2026.11.0 \
  /nix/store/npbs47447wlvh09cva83xn30v6my4cwg-SDL2_gfx-1.1.0 \
  /nix/store/ic5iwhjpv8dbzjqrr41lfigqpni33mgj-SDL2_gfx-1.1.0-dev \
  /nix/store/v2vkc7f4wq3s71hbpsrri6qd3hm6gxmg-hail-0.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/53vg3jad02dgl231l227nny9xzr0kh51-SDL2_gfx-1.1.0 \
  /nix/store/dis58sbix0ysih84v56pz3hm7q3da4kw-freeciv-3.2.7 \
  /nix/store/zwcmlvq3w9zbnsbzsxxxmb82baakiqh2-ultrastardx-2026.11.0 \
  /nix/store/f4gx4njp90hdk4ysg2gfkr77481sjnnb-tennix-1.3.4 \
  /nix/store/91zv3pd79cbd65jwqr48yjki3nxp0wdn-hail-0.5.0 \
  /nix/store/76nv81q46x41v8kga8fib0kvzff78cz2-mepo-1.3.4 \
  /nix/store/s4m8gyiqgp15lc9z87lmd22xhg4r0can-SDL2_gfx-1.1.0-dev
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ljkxg70hl3q5haj71551w0wkcb8fld0w-SDL2_gfx-1.1.0-dev \
  /nix/store/qa547xi1yb693prnb26ixjyj2vch65n3-SDL2_gfx-1.1.0 \
  /nix/store/8h0cxrkyl2xrg6c0pyyx5w0wmbpwr0d7-ultrastardx-2026.11.0
```
---
### `x86_64-linux`

  :x: 21 packages failed to build:

- freedink
- haskellPackages.grid-proto
- haskellPackages.sdl2-gfx
- haskellPackages.spade
- idrisPackages.pacman
- idrisPackages.sdl2
- jimtcl
- openocd
- openocd-adi
- openocd-rp2040
- python313Packages.pysdl2
- cfclient
- python313Packages.vulkan
- python314Packages.pysdl2
- python314Packages.pytmx
- python314Packages.vulkan
- python313Packages.pytmx
- tuxpaint
- upscaler
- tinygo
- go-away

  :white_check_mark: 6 packages built:

- SDL2_gfx
- freeciv_sdl2
- hail
- mepo
- tennix
- ultrastardx

---
### `aarch64-linux`

  :x: 21 packages failed to build:

- freedink
- haskellPackages.grid-proto
- haskellPackages.sdl2-gfx
- haskellPackages.spade
- idrisPackages.pacman
- idrisPackages.sdl2
- jimtcl
- openocd
- openocd-adi
- openocd-rp2040
- cfclient
- python313Packages.pysdl2
- python313Packages.vulkan
- python314Packages.pysdl2
- python314Packages.pytmx
- python314Packages.vulkan
- python313Packages.pytmx
- tuxpaint
- upscaler
- tinygo
- go-away

  :white_check_mark: 6 packages built:

- SDL2_gfx
- freeciv_sdl2
- hail
- mepo
- tennix
- ultrastardx

---
### `aarch64-darwin` (sandbox = true)

  :x: 14 packages failed to build:

- freedink
- go-away
- haskellPackages.sdl2-gfx
- idrisPackages.pacman
- idrisPackages.sdl2
- jimtcl
- openocd
- openocd-adi
- openocd-rp2040
- python313Packages.pysdl2
- python313Packages.pytmx
- python314Packages.pysdl2
- python314Packages.pytmx
- tinygo

  :white_check_mark: 2 packages built:

- SDL2_gfx
- ultrastardx
