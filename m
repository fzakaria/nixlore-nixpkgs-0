From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tskit: 1.0.3 -> 1.0.4
Date: Tue, 03 Nov 2026 08:07:15 +0000
Message-ID: <581855.c6598551234@nixpkgs.nixlore.dev>
In-Reply-To: <581855@nixpkgs.nixlore.dev>
References: <581855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581855#issuecomment-6598551234
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581855`
Commit: [`b3606831b121f3b2da15d7b2263a20235e0479d1`](https://github.com/NixOS/nixpkgs/commit/b3606831b121f3b2da15d7b2263a20235e0479d1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b3606831b121f3b2da15d7b2263a20235e0479d1..pull/581855/head))
Merge: [`85cf36709985d5c3c0ecd10ff98b50703cf32d3e`](https://github.com/NixOS/nixpkgs/commit/85cf36709985d5c3c0ecd10ff98b50703cf32d3e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41598744800/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n1l5ms89lkh87z9xkds9jqkmv17ncnsg-python3.13-pyslim-1.1.1-dist \
  /nix/store/a1d6vs57bp98akl9z7siv6zfrj7xda6l-python3.13-pyslim-1.1.1 \
  /nix/store/qaxpxgpx7kcdzh8lwzpixgzsxvqvnip3-python3.13-tskit-1.0.4-dist \
  /nix/store/84i04kq2nnx7mxcyskxv4nzgs3c0k86z-python3.13-msprime-1.4.4 \
  /nix/store/5ldlplg2qsf44qs8i5fw9sv9hfyxn4qm-python3.14-pyslim-1.1.1 \
  /nix/store/23znh8m2553kd5r0r2hb6ryxrhdwby45-python3.13-tskit-1.0.4 \
  /nix/store/kcc0q6bv85r1b3plvxfpszgp5z69db27-python3.13-msprime-1.4.4-dist \
  /nix/store/cifzw2zg6swhmi8svcrbakw7mcx8lldc-python3.14-msprime-1.4.4-dist \
  /nix/store/8487i2k8nfyscjv55k8yqrm6wwy28drm-python3.14-tskit-1.0.4-dist \
  /nix/store/nmg51d8sqgr9bry95fvp9h0px4y9qrkp-python3.14-tskit-1.0.4 \
  /nix/store/0hsdy5xl009dc0sm8k5ai49k9lag8f3a-python3.14-msprime-1.4.4 \
  /nix/store/4zwpccig2cv0rg9gn8d2na3j09jsdisn-python3.14-pyslim-1.1.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z0ywkidhqpcj1y8v7607acf7y64qw5i8-python3.13-tskit-1.0.4 \
  /nix/store/wh30iblg7rxp6w07002qshfa3y5mnl75-python3.14-tskit-1.0.4 \
  /nix/store/r18gl6s4bwk8c1rbbap3nnbijzvdhmyn-python3.14-msprime-1.4.4-dist \
  /nix/store/0syafjli71whasg48b8i519v450q4nkb-python3.14-pyslim-1.1.1 \
  /nix/store/ym6xlmzjfcxgzjc0ilp9s8znjdlcagac-python3.14-tskit-1.0.4-dist \
  /nix/store/3dxb5xwizm7z1cqxr3dljfp8ndahivyr-python3.14-pyslim-1.1.1-dist \
  /nix/store/ynqpaal8jgvkm83rnwh2vs2qy1wafcci-python3.13-msprime-1.4.4-dist \
  /nix/store/3qq2sfd4r8clqmifky91fsp4dmk73hhq-python3.13-msprime-1.4.4 \
  /nix/store/z1yhn5s93a7nyf1qayxs0cz3zhq9isdl-python3.13-pyslim-1.1.1-dist \
  /nix/store/1rkhx1k5s6x5sd393rjj61hpn8nmkdix-python3.13-pyslim-1.1.1 \
  /nix/store/g8raa0k3bvwbhvr58qy2dg81fv8mg0g4-python3.14-msprime-1.4.4 \
  /nix/store/ivxz38i2hf9vcw0rlyrf5wclnk1ipn2q-python3.13-tskit-1.0.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bajvws6hilz8nq7b17g8qvdds537q3y3-python3.14-tskit-1.0.4 \
  /nix/store/wvl41xmfcdqfj87aid3zkl35055zqs6a-python3.13-pyslim-1.1.1-dist \
  /nix/store/qn51gjd3537nkjc83dr64h39ijrxz2a6-python3.14-msprime-1.4.4 \
  /nix/store/csyvqqcjxwfr6x5531rn266az75h4wir-python3.13-tskit-1.0.4-dist \
  /nix/store/ji5yx7bv3856kbm5m6ki7x1h8p9k3md2-python3.14-pyslim-1.1.1-dist \
  /nix/store/h7s62rm2hfmaaqk7y7gpfsgn7znhgwwa-python3.13-msprime-1.4.4-dist \
  /nix/store/py6nirnwr6gxkgql5kniri4xwpcixyhi-python3.13-msprime-1.4.4 \
  /nix/store/96zc3v4lb2h3rics2dacqj7gcq8yqf13-python3.13-tskit-1.0.4 \
  /nix/store/a1z83sdy1fr9kkz66b2x5pvhcgpna6zf-python3.14-msprime-1.4.4-dist \
  /nix/store/by7qymlwjdn6jjb5cfk0yqv68w4lw001-python3.14-pyslim-1.1.1 \
  /nix/store/80zqg2dz85wdmnb9y4miljzif9ws9rvy-python3.13-pyslim-1.1.1 \
  /nix/store/lwjn2764c358hm4bnmdp5xva0bzbli6z-python3.14-tskit-1.0.4-dist
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.tskit
- python314Packages.msprime
- python314Packages.pyslim
- python314Packages.tskit
- python313Packages.msprime
- python313Packages.pyslim

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.tskit
- python313Packages.msprime
- python313Packages.pyslim
- python314Packages.tskit
- python314Packages.msprime
- python314Packages.pyslim

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- python313Packages.msprime
- python313Packages.pyslim
- python313Packages.tskit
- python314Packages.msprime
- python314Packages.pyslim
- python314Packages.tskit
