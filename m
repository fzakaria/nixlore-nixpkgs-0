From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mozjpeg_lossless_optimization: 1.3.2 -> 1.3.3
Date: Fri, 13 Nov 2026 08:14:14 +0000
Message-ID: <587262.c6847722924@nixpkgs.nixlore.dev>
In-Reply-To: <587262@nixpkgs.nixlore.dev>
References: <587262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587262#issuecomment-6847722924
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587262`
Commit: [`ee4b468600ee362d2fc7270372888ede1d0d37b4`](https://github.com/NixOS/nixpkgs/commit/ee4b468600ee362d2fc7270372888ede1d0d37b4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ee4b468600ee362d2fc7270372888ede1d0d37b4..pull/587262/head))
Merge: [`6511a239c3c3db136013c244e6abbfcc5cd400c3`](https://github.com/NixOS/nixpkgs/commit/6511a239c3c3db136013c244e6abbfcc5cd400c3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43390744639/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6r2cbwyp8dg4pn2fky44l6d7drzr8f8d-python3.13-mozjpeg_lossless_optimization-1.3.3 \
  /nix/store/sr3n0qxfn6wrc6iyrq4w950dpdgi0pwc-python3.14-mozjpeg_lossless_optimization-1.3.3 \
  /nix/store/135k6npk9sx4yl64c2m81ppn026cbpif-python3.14-mozjpeg_lossless_optimization-1.3.3-dist \
  /nix/store/5xvg0s4g0m2axafyndx5vx6k5mna2qn0-kcc-9.6.2-dist \
  /nix/store/nimnkx37zqbp4gpkz4i20ygpjfc2d69r-python3.13-mozjpeg_lossless_optimization-1.3.3-dist \
  /nix/store/i4nsax66dnyk9gq7v3mgfvvf1p677qpg-kcc-9.6.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/njyxijw44w6h20ymxjs0f64ilviw6dgb-python3.13-mozjpeg_lossless_optimization-1.3.3 \
  /nix/store/xr60f4lsp4gx0dz6l1cir06zsp4nyfvx-python3.14-mozjpeg_lossless_optimization-1.3.3 \
  /nix/store/94876mqwvaa95rqz1ddxigfz67jwc294-python3.14-mozjpeg_lossless_optimization-1.3.3-dist \
  /nix/store/wz9n2zcvy8f2mph9n570xhar0gfcp331-kcc-9.6.2-dist \
  /nix/store/ib7d4p9fqkdhig1x81ip3x2dnc20sj7a-python3.13-mozjpeg_lossless_optimization-1.3.3-dist \
  /nix/store/kqv1s51fa5pir570y8bncib4s1y5nbp3-kcc-9.6.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lyf6bhfdnlwhw5mfzviq2y5zm0kpcqsi-python3.14-mozjpeg_lossless_optimization-1.3.3-dist \
  /nix/store/vxlxf90l0zmray4rz8q2zbx6nv20cki2-python3.13-mozjpeg_lossless_optimization-1.3.3 \
  /nix/store/hjcwraw93w11sk55ny599ijbbhp180h0-python3.13-mozjpeg_lossless_optimization-1.3.3-dist \
  /nix/store/253kym9bgl9yr6mfhvk73pi2k59kbdpb-python3.14-mozjpeg_lossless_optimization-1.3.3
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.mozjpeg_lossless_optimization
- python313Packages.mozjpeg_lossless_optimization
- kcc

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.mozjpeg_lossless_optimization
- python313Packages.mozjpeg_lossless_optimization
- kcc

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.mozjpeg_lossless_optimization
- python314Packages.mozjpeg_lossless_optimization
