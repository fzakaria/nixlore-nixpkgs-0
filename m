From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.azure-mgmt-servicefabricmanagedclusters: 2.1.0b3 -> 3.0.0
Date: Fri, 30 Oct 2026 22:33:31 +0000
Message-ID: <541091.c6534911161@nixpkgs.nixlore.dev>
In-Reply-To: <541091@nixpkgs.nixlore.dev>
References: <541091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541091#issuecomment-6534911161
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 541091 --eval local`
Commit: [`224e3bac4254033e82fb001dfed0a0093c2313bd`](https://github.com/NixOS/nixpkgs/commit/224e3bac4254033e82fb001dfed0a0093c2313bd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/224e3bac4254033e82fb001dfed0a0093c2313bd..pull/541091/head))
Merge: [`1575af927bb36985ccfff2f6347d7ceffee98345`](https://github.com/NixOS/nixpkgs/commit/1575af927bb36985ccfff2f6347d7ceffee98345)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41137360147/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j5v8ngnfwh2yrbxw530dhks4fqw6fp6s-python3.13-azure-mgmt-servicefabricmanagedclusters-3.0.0 \
  /nix/store/zlpgfiw2cz7sc2faclwi1q99zifhm4wz-python3.14-azure-mgmt-servicefabricmanagedclusters-3.0.0 \
  /nix/store/8nnxq8ddhbdcg38zgs0ihqpbcrhm9gly-python3.13-azure-mgmt-servicefabricmanagedclusters-3.0.0-dist \
  /nix/store/pkq0sa74pl01f2fk9kw433hshsszvnkj-python3.14-azure-mgmt-servicefabricmanagedclusters-3.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j7qnqpy6ijv01na0ms9bpc1bvq0n4c4w-python3.14-azure-mgmt-servicefabricmanagedclusters-3.0.0 \
  /nix/store/jhzbgpfg7s7anamk86k55ms7l54xiilc-python3.13-azure-mgmt-servicefabricmanagedclusters-3.0.0-dist \
  /nix/store/q13lyv5s6hnfzf322jby023ba676drd3-python3.13-azure-mgmt-servicefabricmanagedclusters-3.0.0 \
  /nix/store/z1vx4njy9vz8aivdjskcj7xzbzfkgx19-python3.14-azure-mgmt-servicefabricmanagedclusters-3.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/khayrcw9i3i26vbhcsrh8yfnjcb9f1as-python3.14-azure-mgmt-servicefabricmanagedclusters-3.0.0-dist \
  /nix/store/hhhmaavpmv0zjr25z1r2kpcya9z9s91g-python3.13-azure-mgmt-servicefabricmanagedclusters-3.0.0-dist \
  /nix/store/0h29pmaiz0pvqpj74mhn7c2qz87igxbz-python3.13-azure-mgmt-servicefabricmanagedclusters-3.0.0 \
  /nix/store/h2hyas5jhpigs7lph879w4fqrg0y0gbl-python3.14-azure-mgmt-servicefabricmanagedclusters-3.0.0
```
---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- aks-mcp-server
- azure-mcp
- azure-cli
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 2 packages built:

- python314Packages.azure-mgmt-servicefabricmanagedclusters
- python313Packages.azure-mgmt-servicefabricmanagedclusters

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- azure-cli
- aks-mcp-server
- azure-mcp

  :white_check_mark: 2 packages built:

- python314Packages.azure-mgmt-servicefabricmanagedclusters
- python313Packages.azure-mgmt-servicefabricmanagedclusters

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 4 packages marked as broken and skipped:

- aks-mcp-server
- azure-cli
- azure-mcp
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 2 packages built:

- python313Packages.azure-mgmt-servicefabricmanagedclusters
- python314Packages.azure-mgmt-servicefabricmanagedclusters
