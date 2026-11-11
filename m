From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-keyvault-certificates: 4.11.3 -> 4.12.0
Date: Wed, 11 Nov 2026 14:05:43 +0000
Message-ID: <584755.c6797962320@nixpkgs.nixlore.dev>
In-Reply-To: <584755@nixpkgs.nixlore.dev>
References: <584755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584755#issuecomment-6797962320
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584755`
Commit: [`a7e4f70d69968a39c20b2e1513015163855bac71`](https://github.com/NixOS/nixpkgs/commit/a7e4f70d69968a39c20b2e1513015163855bac71) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a7e4f70d69968a39c20b2e1513015163855bac71..pull/584755/head))
Merge: [`37a758dff7a6e11ffc35b62cd43377fd6f29924d`](https://github.com/NixOS/nixpkgs/commit/37a758dff7a6e11ffc35b62cd43377fd6f29924d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43033950269/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ssivwwi085fvn9pxh5wma8kzspv0hh41-vscode-extension-ms-azuretools-vscode-bicep-0.48.1 \
  /nix/store/vnflp161fbsh57bfxcqfpcvg1riv7vzs-python3.14-azure-keyvault-4.2.0 \
  /nix/store/pi2v8mpghhxyd49hfgwp6064cc9zrg95-python3.14-azure-cli-2.91.0-dist \
  /nix/store/aa8mdgy1jpz3pxva2g4acz5cbyidlndc-python3.14-azure-cli-2.91.0 \
  /nix/store/6f16jqz5llc5x4d7qdh46vc9qvd32gm5-python3.13-azure-keyvault-4.2.0-dist \
  /nix/store/2sy9walmq1ycg57n5x9gzfrdpzn16nlx-python3.14-azure-keyvault-4.2.0-dist \
  /nix/store/bw8j3lshbir0lwsbza4cyipww0mjcnh1-python3.13-azure-keyvault-certificates-4.12.0 \
  /nix/store/fw6cawfkdqq7a8ksfq4s608hdl4k62rk-python3.13-azure-keyvault-certificates-4.12.0-dist \
  /nix/store/gb4klqhqsqddgcyvjy1r7d80jhs8yr1y-azure-mcp-3.0.0-beta.33 \
  /nix/store/xgcw7d33my7zph9hc3v0mnnxbham189q-aks-mcp-server-0.0.20 \
  /nix/store/n6sw6z77kjfqq9sxxnwl4ghk9g17p3pk-python3.13-azure-keyvault-4.2.0 \
  /nix/store/j9n4gd10a6v26zwfwj5g8vwfjl9x01n8-python3.14-azure-keyvault-certificates-4.12.0 \
  /nix/store/vlnp9v3w4r9jbp5v99g77b0f8b37clsa-python3.14-azure-keyvault-certificates-4.12.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fw9n3ap2b3ijwc170wvdayj07lkpba1w-python3.14-azure-keyvault-certificates-4.12.0 \
  /nix/store/7j9q3cwj8zadzcmvrsfsqglwa2bczszg-azure-mcp-3.0.0-beta.33 \
  /nix/store/pw758klxa0xbg34psmy4h4m0ng0cc3qz-python3.13-azure-keyvault-4.2.0 \
  /nix/store/15r8wbl0yqxp3mf45bcczs1ysh347a0w-aks-mcp-server-0.0.20 \
  /nix/store/hqk4amjffy1h3v4apa5xqkcpjmvlmlqf-python3.14-azure-keyvault-4.2.0 \
  /nix/store/14lb1knjww86dlmkp3g0x2fwxmzbgbaj-python3.14-azure-keyvault-certificates-4.12.0-dist \
  /nix/store/68nc1nvrpdsqmml3w2vvlzm679gz8kfh-python3.14-azure-cli-2.91.0-dist \
  /nix/store/hiiqidjkgb10xqd3c828ql7b6dkx7vsk-python3.13-azure-keyvault-certificates-4.12.0 \
  /nix/store/82xdpdaw81cligy418ym76k17ypq4fr8-python3.14-azure-keyvault-4.2.0-dist \
  /nix/store/r3v3circ61qm1swywv8py31vvkw84v95-python3.13-azure-keyvault-4.2.0-dist \
  /nix/store/s4c0fx0pzln6kmdkx0k99j5p4mj4nfkh-python3.13-azure-keyvault-certificates-4.12.0-dist \
  /nix/store/rfhal4g33vh4jknh0f8rac9psc5bl6n0-python3.14-azure-cli-2.91.0
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- azure-cli
- aks-mcp-server
- azure-mcp
- python314Packages.azure-keyvault
- python314Packages.azure-keyvault-certificates
- python313Packages.azure-keyvault-certificates
- python313Packages.azure-keyvault
- vscode-extensions.ms-azuretools.vscode-bicep

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- azure-mcp
- azure-cli
- aks-mcp-server
- python314Packages.azure-keyvault
- python314Packages.azure-keyvault-certificates
- python313Packages.azure-keyvault-certificates
- python313Packages.azure-keyvault

---
### `aarch64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- aks-mcp-server
- azure-cli
- azure-mcp
- python313Packages.azure-keyvault
- python313Packages.azure-keyvault-certificates
- python314Packages.azure-keyvault
- python314Packages.azure-keyvault-certificates
- vscode-extensions.ms-azuretools.vscode-bicep
