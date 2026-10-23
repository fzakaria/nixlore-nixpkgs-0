From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-keyvault-securitydomain: 1.0.0b1 -> 1.0.0b4
Date: Fri, 23 Oct 2026 04:45:42 +0000
Message-ID: <557656.c6357595362@nixpkgs.nixlore.dev>
In-Reply-To: <557656@nixpkgs.nixlore.dev>
References: <557656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557656#issuecomment-6357595362
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 557656`
Commit: [`2d69f533c908f39b3dfa5466b8b64f71497c055b`](https://github.com/NixOS/nixpkgs/commit/2d69f533c908f39b3dfa5466b8b64f71497c055b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d69f533c908f39b3dfa5466b8b64f71497c055b..pull/557656/head))
Merge: [`dbb2b8e03df73c8e9d65b01d3d9aff8c9fbb7d1b`](https://github.com/NixOS/nixpkgs/commit/dbb2b8e03df73c8e9d65b01d3d9aff8c9fbb7d1b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39901294028/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ksq6nbbzx8zdwjd5sm4g6skmlr6ixk11-python3.13-azure-keyvault-securitydomain-1.0.0b4-dist \
  /nix/store/hrjc9nbbbw8q727iibh4xc4b98yg6n3y-python3.13-azure-keyvault-securitydomain-1.0.0b4 \
  /nix/store/hirhfp0hsibpm39nj08scpg14v433c54-python3.14-azure-keyvault-securitydomain-1.0.0b4-dist \
  /nix/store/ajw6z16ylw6ldsyc076mdjmq1kvx8waz-python3.14-azure-keyvault-securitydomain-1.0.0b4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n6j082rc1mwwxwkwb906a26il3gl13qj-python3.13-azure-keyvault-securitydomain-1.0.0b4-dist \
  /nix/store/zrhfi0ysz6wn9w6h6qs32r7chzlvzfby-python3.13-azure-keyvault-securitydomain-1.0.0b4 \
  /nix/store/khwwygakj30cy5vizmvl6sif568wc949-python3.14-azure-keyvault-securitydomain-1.0.0b4 \
  /nix/store/30wvkdf7p5qm6rgv24jdkpkm9hlzsksz-python3.14-azure-keyvault-securitydomain-1.0.0b4-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cdq48gz8cy4y2qy7p3vb47dbkrqlgd4c-python3.13-azure-keyvault-securitydomain-1.0.0b4-dist \
  /nix/store/83pbglj11aqip5hpjsrzz0iz4mknvs55-python3.13-azure-keyvault-securitydomain-1.0.0b4 \
  /nix/store/hnyrnnx9iir2n3p536nih5cy02807bwr-python3.14-azure-keyvault-securitydomain-1.0.0b4-dist \
  /nix/store/afk14wjs5d08zh9j489flr0hzcy6q04x-python3.14-azure-keyvault-securitydomain-1.0.0b4
```
---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- aks-mcp-server
- azure-mcp
- azure-cli
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 2 packages built:

- python314Packages.azure-keyvault-securitydomain
- python313Packages.azure-keyvault-securitydomain

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- azure-cli
- aks-mcp-server
- azure-mcp

  :white_check_mark: 2 packages built:

- python314Packages.azure-keyvault-securitydomain
- python313Packages.azure-keyvault-securitydomain

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 4 packages marked as broken and skipped:

- aks-mcp-server
- azure-cli
- azure-mcp
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 2 packages built:

- python313Packages.azure-keyvault-securitydomain
- python314Packages.azure-keyvault-securitydomain
