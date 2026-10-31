From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-mgmt-postgresqlflexibleservers: 3.0.0b1 -> 3.0.0
Date: Sat, 31 Oct 2026 10:52:58 +0000
Message-ID: <498561.c6542456741@nixpkgs.nixlore.dev>
In-Reply-To: <498561@nixpkgs.nixlore.dev>
References: <498561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498561#issuecomment-6542456741
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 498561 --eval local`
Commit: [`24fd25c2c47a52a296868b70541f5bf93c08f72c`](https://github.com/NixOS/nixpkgs/commit/24fd25c2c47a52a296868b70541f5bf93c08f72c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/24fd25c2c47a52a296868b70541f5bf93c08f72c..pull/498561/head))
Merge: [`edd998ee6934b915945d741cbd4b6a5c4343f3ff`](https://github.com/NixOS/nixpkgs/commit/edd998ee6934b915945d741cbd4b6a5c4343f3ff)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41190432365/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p1l3z83l74571w4k27snkw9rz1lqpgk3-python3.13-azure-mgmt-postgresqlflexibleservers-2.0.0 \
  /nix/store/4vp6hpnjmg2x69x3icdbg09qwz74drwz-prowler-5.47.0 \
  /nix/store/hyq6cyhn4b6jl84bvw0jnsm8p99bip80-azurefox-1.5.0-dist \
  /nix/store/ypwq8zrksly1sfldz1yb85sp0w8xcgsz-prowler-5.47.0-dist \
  /nix/store/6k8gcri9wxilwj2af2661yaacjjzcyq4-python3.14-azure-mgmt-postgresqlflexibleservers-2.0.0 \
  /nix/store/x03yaqly0krrjvbdcw70d8jclrzwaa9b-python3.13-azure-mgmt-postgresqlflexibleservers-2.0.0-dist \
  /nix/store/s8fwsxqwh9b0pa0dgx11q6dwxd7ixaml-python3.14-azure-mgmt-postgresqlflexibleservers-2.0.0-dist \
  /nix/store/jhzca2anbpr79p98cz064n2ngy8azsc9-azurefox-1.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h6x9sh31sg2sdndh3xsbwwwh044r8y1z-prowler-5.47.0 \
  /nix/store/frvr0krqwjigln0fllvd0m7lm9jqib0y-prowler-5.47.0-dist \
  /nix/store/l0y1jishcvh0nzrmyhs5ly7sapkhz9bf-python3.13-azure-mgmt-postgresqlflexibleservers-2.0.0-dist \
  /nix/store/h62d7w5r0c5cvgai9fzz6bq8mxhkn3l0-azurefox-1.5.0 \
  /nix/store/crnnl7sb003frcs2mi05qnsba6m0q68s-python3.13-azure-mgmt-postgresqlflexibleservers-2.0.0 \
  /nix/store/05lfgkb8vl90309n8k31n0qw110pq7jx-python3.14-azure-mgmt-postgresqlflexibleservers-2.0.0-dist \
  /nix/store/525h029sr0qwn6hg60rikh5gilizkzrk-azurefox-1.5.0-dist \
  /nix/store/pk62ji9czxkfgf528zra7glg66h5j7f8-python3.14-azure-mgmt-postgresqlflexibleservers-2.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kz635wjyb2vkqdnwbd64rhxrrafpnql7-azurefox-1.5.0 \
  /nix/store/8mzcmi0n6rk0flkqdmd5rx8zrhnsa1q7-python3.14-azure-mgmt-postgresqlflexibleservers-2.0.0 \
  /nix/store/mbfgzamckyv61a9z7j8bpaps3hlqqh67-python3.13-azure-mgmt-postgresqlflexibleservers-2.0.0-dist \
  /nix/store/dzdb8aw72932wlm6yh8cq144qm0qwkfb-python3.14-azure-mgmt-postgresqlflexibleservers-2.0.0-dist \
  /nix/store/cpr0yqp27cc7p8qq46y1fs1hr9a4wvca-prowler-5.47.0-dist \
  /nix/store/0gl6khzv8qlwi1pkjdb7is1acipb88y5-prowler-5.47.0 \
  /nix/store/5ps0aix1mwa955fz6m06s4ip6r5r2vrg-python3.13-azure-mgmt-postgresqlflexibleservers-2.0.0 \
  /nix/store/nz4vxlkiczm526nnmxbhii0643mx11rb-azurefox-1.5.0-dist
```
---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- azure-cli
- aks-mcp-server
- azure-mcp
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 4 packages built:

- azurefox
- python314Packages.azure-mgmt-postgresqlflexibleservers
- python313Packages.azure-mgmt-postgresqlflexibleservers
- prowler

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- aks-mcp-server
- azure-cli
- azure-mcp

  :white_check_mark: 4 packages built:

- azurefox
- python314Packages.azure-mgmt-postgresqlflexibleservers
- python313Packages.azure-mgmt-postgresqlflexibleservers
- prowler

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 4 packages marked as broken and skipped:

- aks-mcp-server
- azure-cli
- azure-mcp
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 4 packages built:

- azurefox
- prowler
- python313Packages.azure-mgmt-postgresqlflexibleservers
- python314Packages.azure-mgmt-postgresqlflexibleservers
