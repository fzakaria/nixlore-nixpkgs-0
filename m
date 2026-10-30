From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmamba: 2.9.0 -> 2.10.0
Date: Fri, 30 Oct 2026 08:37:53 +0000
Message-ID: <579788.c6518642142@nixpkgs.nixlore.dev>
In-Reply-To: <579788@nixpkgs.nixlore.dev>
References: <579788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579788#issuecomment-6518642142
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579788`
Commit: [`0081a48e7d890b665828aa6df93a0ec80d2847be`](https://github.com/NixOS/nixpkgs/commit/0081a48e7d890b665828aa6df93a0ec80d2847be) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0081a48e7d890b665828aa6df93a0ec80d2847be..pull/579788/head))
Merge: [`900b5ceeb95925a2965a050770354d8ddc958838`](https://github.com/NixOS/nixpkgs/commit/900b5ceeb95925a2965a050770354d8ddc958838)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41025544781/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/alb0gi05m2l6bs0bkz9l79skqi7grssk-mamba-cpp-2.10.0 \
  /nix/store/661c37ws5ka9jag0f18q6la1jm5383w7-python3.14-libmambapy-2.10.0-dist \
  /nix/store/58g8d0l7w2f697q79jck78vi2fn6pxa6-libmamba-2.10.0 \
  /nix/store/yd3k6hbdymxwjhpw2xdsl4cihyzbnn7c-python3.13-libmambapy-2.10.0 \
  /nix/store/fqydzww8jx7wggjl8s56fbdlsayi1hkm-python3.13-libmambapy-2.10.0-dist \
  /nix/store/bcgjkk9p70q4n7mpbcdsfki8pn137j0d-python3.13-conda-26.9.4-dist \
  /nix/store/7i6vjsvsaapqznsvrwlfa6l4gpsybiln-python3.14-conda-libmamba-solver-26.4.2-dist \
  /nix/store/7yhbdskg67q14fbbgkfznzyqjib0xxhx-python3.14-conda-26.9.4 \
  /nix/store/am0m74qm2d72c2n0xmg7fgawaf1l5vc4-python3.13-conda-libmamba-solver-26.4.2 \
  /nix/store/msb5dl8b4c56dr436hyxgikn3ll3xagd-python3.13-conda-libmamba-solver-26.4.2-dist \
  /nix/store/izxilwhw797al30g98fsafqvah3d2i24-python3.14-conda-26.9.4-dist \
  /nix/store/mlifj9z70zyfpx0zx98wazy0isjfj807-python3.13-conda-26.9.4 \
  /nix/store/lm682y8vh7698ja90k3nk0qp5i5ddbzf-python3.14-libmambapy-2.10.0 \
  /nix/store/vgwm1pgks04ww2y9inip1nygb8kfckvp-python3.14-conda-libmamba-solver-26.4.2 \
  /nix/store/i4sfw1sn48m8q8vpwkvrc9ln3y70sa6b-micromamba-2.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zbhjrnrs1pfifld0fqv2r3xc2w6lwcaz-python3.14-libmambapy-2.10.0-dist \
  /nix/store/5n1q1482f9q6mi8xbr3ag5adrrc1jyzr-libmamba-2.10.0 \
  /nix/store/ybc38absc0lda1s08l0dy7gimaywq54s-python3.13-conda-26.9.4-dist \
  /nix/store/zswq42pidwch1wagw1ccs2c5rla199v9-python3.14-conda-libmamba-solver-26.4.2-dist \
  /nix/store/br0zp8gw6p8cy52ngv21fpdsmnvsc0mz-micromamba-2.10.0 \
  /nix/store/fnvl7ix0si464fg8rpdgaq5zs1zrr5pm-python3.13-conda-libmamba-solver-26.4.2-dist \
  /nix/store/aszj5d7akp4hk9bkgish69y19gnd7cfl-python3.13-conda-26.9.4 \
  /nix/store/vchvp9xnrqkpvxyszwbmf9p2bxmhi1zf-python3.14-conda-26.9.4 \
  /nix/store/nzyzriy1c4hpih80g9nzh8hfchckrvyl-python3.14-conda-26.9.4-dist \
  /nix/store/42wrrfpbhhwll8vlk4n0dxjphviyvfl6-python3.14-conda-libmamba-solver-26.4.2 \
  /nix/store/7f3w97wd047m1ix1clar5nvpf37i2i9j-python3.13-libmambapy-2.10.0-dist \
  /nix/store/hhabmdyg68pnch13zz5ni3blz3hkb4wa-python3.14-libmambapy-2.10.0 \
  /nix/store/qaam619wfn2zzjmqnbpgskl51mk56sih-python3.13-conda-libmamba-solver-26.4.2 \
  /nix/store/5b77r6i0fn2hr9ws02jw0l60826nz201-python3.13-libmambapy-2.10.0 \
  /nix/store/zb8zm35lc4pzh6ymdaflv667qgy3bdjc-mamba-cpp-2.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- libmamba
- mamba-cpp
- micromamba
- python313Packages.libmambapy
- python313Packages.conda-libmamba-solver
- python314Packages.conda-libmamba-solver
- python314Packages.libmambapy
- python314Packages.conda
- python313Packages.conda

---
### `aarch64-linux`

  :white_check_mark: 9 packages built:

- libmamba
- mamba-cpp
- micromamba
- python313Packages.libmambapy
- python313Packages.conda-libmamba-solver
- python314Packages.conda-libmamba-solver
- python314Packages.libmambapy
- python314Packages.conda
- python313Packages.conda

---
### `aarch64-darwin` (sandbox = true)

  :x: 9 packages failed to build:

- libmamba
- mamba-cpp
- micromamba
- python313Packages.conda
- python313Packages.conda-libmamba-solver
- python313Packages.libmambapy
- python314Packages.conda
- python314Packages.conda-libmamba-solver
- python314Packages.libmambapy
