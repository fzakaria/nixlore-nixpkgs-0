From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pallets-sphinx-themes: 2.3.0 -> 2.5.0
Date: Sat, 31 Oct 2026 12:33:21 +0000
Message-ID: <494689.c6543408640@nixpkgs.nixlore.dev>
In-Reply-To: <494689@nixpkgs.nixlore.dev>
References: <494689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494689#issuecomment-6543408640
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 494689 --eval local`
Commit: [`69fd0f70bda631c072496b56a92476648453e7e1`](https://github.com/NixOS/nixpkgs/commit/69fd0f70bda631c072496b56a92476648453e7e1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/69fd0f70bda631c072496b56a92476648453e7e1..pull/494689/head))
Merge: [`eda913096487c2c1ce7891e25c137e8009bae188`](https://github.com/NixOS/nixpkgs/commit/eda913096487c2c1ce7891e25c137e8009bae188)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41197826681/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p7caqbkc2wibgf33wbm6dsjyp3h3ylq2-python3.14-pallets-sphinx-themes-2.5.0-dist \
  /nix/store/y8vz1z2gwmymp9v5qngsk9c8g24182zr-python3.14-pallets-sphinx-themes-2.5.0 \
  /nix/store/yvf8p15azga2v6bdr0f5kz1a55plz1ax-python3.13-pallets-sphinx-themes-2.5.0-dist \
  /nix/store/z464syk1nbr5vmh6ac7qs2amgsgiyw7c-python3.13-pallets-sphinx-themes-2.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/882znvjinjd9s56257yi99lhn4c4r4rz-python3.14-pallets-sphinx-themes-2.5.0 \
  /nix/store/8j3l2n2wcfb13rccrzqrvd7pyh5vc38v-python3.13-pallets-sphinx-themes-2.5.0-dist \
  /nix/store/3xhq2qm003vvl5insr4xqyx9mjmccn8c-python3.14-pallets-sphinx-themes-2.5.0-dist \
  /nix/store/fqc74frs7z0rc6r2vl92isjqqniq6sar-python3.13-pallets-sphinx-themes-2.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wii8wlw7apqc7qfxd1x2nvkhshf4ikrq-python3.14-pallets-sphinx-themes-2.5.0-dist \
  /nix/store/l12z2nf9cv52c2dahfaymy9vmddvyciz-python3.14-pallets-sphinx-themes-2.5.0 \
  /nix/store/w4hi706h0dc3s4lzqfqgqrs9k3mflayg-python3.13-pallets-sphinx-themes-2.5.0 \
  /nix/store/6xiwjp0fcx538glmp9v601c49zikbnck-python3.13-pallets-sphinx-themes-2.5.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pallets-sphinx-themes
- python313Packages.pallets-sphinx-themes

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.pallets-sphinx-themes
- python313Packages.pallets-sphinx-themes

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pallets-sphinx-themes
- python314Packages.pallets-sphinx-themes
