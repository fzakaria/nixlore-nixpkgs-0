From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.quantile-forest: 1.4.2 -> 1.5.0
Date: Wed, 11 Nov 2026 12:12:57 +0000
Message-ID: <586044.c6795479619@nixpkgs.nixlore.dev>
In-Reply-To: <586044@nixpkgs.nixlore.dev>
References: <586044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586044#issuecomment-6795479619
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586044`
Commit: [`17d9048550e67f4696b0c2e37c103c75aed372b7`](https://github.com/NixOS/nixpkgs/commit/17d9048550e67f4696b0c2e37c103c75aed372b7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/17d9048550e67f4696b0c2e37c103c75aed372b7..pull/586044/head))
Merge: [`462b97e6fddea44487a5c7be822cf19663649616`](https://github.com/NixOS/nixpkgs/commit/462b97e6fddea44487a5c7be822cf19663649616)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43017638669/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2bp2f1hwcfvmrg0i87k42k4944knxajw-python3.14-quantile-forest-1.5.0-dist \
  /nix/store/phj662qi7lnc5rkcas6zyysxpj8zgddk-python3.14-quantile-forest-1.5.0 \
  /nix/store/pl0y892ygh37xd0qqf3hisgs1284nvf9-python3.13-quantile-forest-1.5.0 \
  /nix/store/j3dhgcm3d15fqmjkjwaxw1yj8vxvfx8r-python3.13-quantile-forest-1.5.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ysckyykl8r9h6khwqm6dz27a4n6biyp3-python3.13-quantile-forest-1.5.0-dist \
  /nix/store/vpq8443xr4gvfl2zww1cp8grvi7q3nvd-python3.14-quantile-forest-1.5.0-dist \
  /nix/store/2ixi7k37pcjgx2hrx5zggkh55mmvh0zs-python3.14-quantile-forest-1.5.0 \
  /nix/store/32lg2plbixf30rlk7jg8cn10j422jsah-python3.13-quantile-forest-1.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7xndmmkiblwkwwrgx6pwkr64rz3nyp2p-python3.13-quantile-forest-1.5.0-dist \
  /nix/store/pzajdwdwqkcncprwf6m3sxwz3c8yyh3r-python3.13-quantile-forest-1.5.0 \
  /nix/store/ky57krs0brpl7v7hhmrkxgfcynbxisi6-python3.14-quantile-forest-1.5.0 \
  /nix/store/rban98p4v2bn7jx4wk6yy9svhc2qdh98-python3.14-quantile-forest-1.5.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.quantile-forest
- python313Packages.quantile-forest

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.quantile-forest
- python313Packages.quantile-forest

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.quantile-forest
- python314Packages.quantile-forest
