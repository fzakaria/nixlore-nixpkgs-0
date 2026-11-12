From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simpleitk: 2.5.6 -> 2.5.7
Date: Thu, 12 Nov 2026 16:48:49 +0000
Message-ID: <587035.c6829951091@nixpkgs.nixlore.dev>
In-Reply-To: <587035@nixpkgs.nixlore.dev>
References: <587035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587035#issuecomment-6829951091
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587035`
Commit: [`7f63ba2028bd1e9b4ed1d6565442cc61b72d91ad`](https://github.com/NixOS/nixpkgs/commit/7f63ba2028bd1e9b4ed1d6565442cc61b72d91ad) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7f63ba2028bd1e9b4ed1d6565442cc61b72d91ad..pull/587035/head))
Merge: [`26bc61a7bf5e6e04f90cd342bd873a3818221e68`](https://github.com/NixOS/nixpkgs/commit/26bc61a7bf5e6e04f90cd342bd873a3818221e68)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43244534007/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xl1w5w5q5hwfxgi0n0j9m5c1lbws4ws2-python3.14-torchio-1.2.1-dist \
  /nix/store/xfp0k5iib12pbf0139p0kqcs98ppzjsm-python3.14-medvol-0.0.20-dist \
  /nix/store/fabc8fp9ysm2imngvszlh12z3xr0kqsg-python3.13-medpy-0.5.2-dist \
  /nix/store/97mg8wsd461v63392xb70f1bp0xc4y1z-python3.14-medvol-0.0.20 \
  /nix/store/qvhjmappfq9hl3wxl6v23xq6qiwlaiqg-python3.13-medvol-0.0.20 \
  /nix/store/wvqq5gg9hczzwdia0vvxggj03a4aa4cs-python3.13-medvol-0.0.20-dist \
  /nix/store/qcxbflbplk9rf6j8yyrbw4sjdd4ypzkc-python3.14-medpy-0.5.2-dist \
  /nix/store/qf61amyif7ryfi33qm2lkpblzi1r55gy-python3.13-napari-nifti-0.0.19-dist \
  /nix/store/fjpf1wp0g2s0wfr359k3z6n4qpr0pbjy-python3.13-medpy-0.5.2 \
  /nix/store/kxym40b1ypwk6z4kgk647g31vcp13j2n-python3.13-simpleitk-2.5.7-dist \
  /nix/store/r0y1qyqlfaajmkgfc308xg3l9ph888kd-python3.14-pyradiomics-3.1.0 \
  /nix/store/fgxh7ln4qvnchdcmdfgzj7rbx4d1nivx-python3.14-medpy-0.5.2 \
  /nix/store/00vcl02wizra45g9zpipd22zg7imz1bp-python3.14-napari-nifti-0.0.19-dist \
  /nix/store/zcxn4pd3h9hbg0cd4znzlj4qrz1g5apf-python3.13-torchio-1.2.1 \
  /nix/store/2bmgb9dkxzkp58dlmgkrlsn5hqcr4mvq-python3.13-napari-nifti-0.0.19 \
  /nix/store/7w4h8lbmsi3i1fvqzy3zczxj32spr9zf-python3.13-simpleitk-2.5.7 \
  /nix/store/gz38pd6wsllqmfmh8z8dhizwz0hnqa6i-python3.14-simpleitk-2.5.7-dist \
  /nix/store/y3hr8dns38qsbfqfza8i5dkjqjw2lkps-python3.14-pyradiomics-3.1.0-dist \
  /nix/store/m1lpbrx8v6pp9frsj4dyd56f7w1q1cpp-python3.13-pyradiomics-3.1.0-dist \
  /nix/store/kcxlwgmgbry4bnvsps2hwiqdp7wdfs7x-python3.14-napari-nifti-0.0.19 \
  /nix/store/4i16f29986xj4lvgbg2lhaq4qn8f6kxp-python3.14-simpleitk-2.5.7 \
  /nix/store/hmrz4v40gys324acdzd166gk9pfaa7rl-python3.14-torchio-1.2.1 \
  /nix/store/ijs1mz2kj2249hxlrw2wk7a41azphajl-python3.13-pyradiomics-3.1.0 \
  /nix/store/7692zamb4mhf3pa47d8m1g62smh7hp2d-python3.13-torchio-1.2.1-dist \
  /nix/store/f75x7ij10y65hfy9n2ax4pd9inlhmlz9-simpleitk-2.5.7
```
---
### `x86_64-linux`

  :white_check_mark: 13 packages built:

- python313Packages.medpy
- python313Packages.medvol
- python313Packages.simpleitk
- python313Packages.napari-nifti
- python314Packages.medpy
- python314Packages.medvol
- python314Packages.napari-nifti
- python314Packages.pyradiomics
- python314Packages.simpleitk
- python313Packages.pyradiomics
- simpleitk
- python313Packages.torchio
- python314Packages.torchio
