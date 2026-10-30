From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-mgmt-managementgroups: 1.1.0 -> 2.0.0
Date: Fri, 30 Oct 2026 23:14:56 +0000
Message-ID: <537654.c6535504366@nixpkgs.nixlore.dev>
In-Reply-To: <537654@nixpkgs.nixlore.dev>
References: <537654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537654#issuecomment-6535504366
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 537654 --eval local`
Commit: [`f4cf176b4685e7ff8a6c06e0bb3b0f0e5d207895`](https://github.com/NixOS/nixpkgs/commit/f4cf176b4685e7ff8a6c06e0bb3b0f0e5d207895) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f4cf176b4685e7ff8a6c06e0bb3b0f0e5d207895..pull/537654/head))
Merge: [`79c8f2e8417357d21029f1535a447dadce0baede`](https://github.com/NixOS/nixpkgs/commit/79c8f2e8417357d21029f1535a447dadce0baede)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41140432621/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ibd2b5hrkksz66029gsdfmwppmpx5zpi-python3.13-azure-mgmt-managementgroups-2.0.0 \
  /nix/store/5vrgqc0dfjn5n0v43l02zlqnlaxwl4k7-python3.14-azure-mgmt-managementgroups-2.0.0 \
  /nix/store/g0x5h4wky4f029xklgadd8ddxgxz6zim-python3.13-azure-mgmt-managementgroups-2.0.0-dist \
  /nix/store/5c7gk9g2vhk70938yrq4640xsjjyqycf-python3.14-azure-mgmt-managementgroups-2.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2px6y4sy9xz9404chd5dz5w2b88n0y4b-python3.13-azure-mgmt-managementgroups-2.0.0 \
  /nix/store/qzdlricw4nb9lcm3xxm0igidby8lpd7g-python3.13-azure-mgmt-managementgroups-2.0.0-dist \
  /nix/store/x2dhc8nd0kpfh81icrvrv4pq1x0z4kw0-python3.14-azure-mgmt-managementgroups-2.0.0 \
  /nix/store/8f38k82y35iwbq4sk7lzivngb6g7iln2-python3.14-azure-mgmt-managementgroups-2.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c2rqqpg7aas3qhgzh2a8rppdnnmb13iv-python3.13-azure-mgmt-managementgroups-2.0.0-dist \
  /nix/store/nh0cqlxicjzm8jpilgs6il80wp72jl79-python3.14-azure-mgmt-managementgroups-2.0.0 \
  /nix/store/sb8md73z9qp92gbhh9dgjf4nwm97bqp0-python3.13-azure-mgmt-managementgroups-2.0.0 \
  /nix/store/2816m700bnbgvckj6bbqmv1i96qsva11-python3.14-azure-mgmt-managementgroups-2.0.0-dist
```
---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- aks-mcp-server
- azure-cli
- azure-mcp
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 2 packages built:

- python314Packages.azure-mgmt-managementgroups
- python313Packages.azure-mgmt-managementgroups

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- azure-mcp
- azure-cli
- aks-mcp-server

  :white_check_mark: 2 packages built:

- python314Packages.azure-mgmt-managementgroups
- python313Packages.azure-mgmt-managementgroups

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 4 packages marked as broken and skipped:

- aks-mcp-server
- azure-cli
- azure-mcp
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 2 packages built:

- python313Packages.azure-mgmt-managementgroups
- python314Packages.azure-mgmt-managementgroups
