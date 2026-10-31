From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-mgmt-batch: 18.0.0 -> 20.0.0
Date: Sat, 31 Oct 2026 09:31:57 +0000
Message-ID: <501064.c6541728908@nixpkgs.nixlore.dev>
In-Reply-To: <501064@nixpkgs.nixlore.dev>
References: <501064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501064#issuecomment-6541728908
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 501064 --eval local`
Commit: [`67c0fca566068004031b6349f1cf55c86355a2e4`](https://github.com/NixOS/nixpkgs/commit/67c0fca566068004031b6349f1cf55c86355a2e4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/67c0fca566068004031b6349f1cf55c86355a2e4..pull/501064/head))
Merge: [`a766785e98c1f02534225d45fdbdcd3ea28e0726`](https://github.com/NixOS/nixpkgs/commit/a766785e98c1f02534225d45fdbdcd3ea28e0726)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41187616878/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zmxvcaj0bd40z46hbl4s6rkr7agg7vxa-python3.14-azure-mgmt-batch-19.0.0 \
  /nix/store/6zmkn2lg9a2lfjy2zcr737widkvcy192-python3.14-azure-mgmt-batch-19.0.0-dist \
  /nix/store/zhlf4g13cm27anmw94w0nh9h1kinkkml-python3.13-azure-mgmt-batch-19.0.0-dist \
  /nix/store/5pl69m8a8p8czgr6lyw299vz757m3m2d-python3.13-azure-mgmt-batch-19.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0hhbz5qajrxdd1a3kbgd2800mmpsyh8v-python3.13-azure-mgmt-batch-19.0.0 \
  /nix/store/8w9fqfaycl2bjkjxd0wmf9nanrlf9rz8-python3.14-azure-mgmt-batch-19.0.0 \
  /nix/store/20sfmmd5rdn9nsgvjhysjaqlqy53zbja-python3.13-azure-mgmt-batch-19.0.0-dist \
  /nix/store/lzaxvdfkazb7ci98vnag5031jgkabn88-python3.14-azure-mgmt-batch-19.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ilcafabsq88g095zcjd115l8mi7n10fs-python3.13-azure-mgmt-batch-19.0.0 \
  /nix/store/rd2nwnl5in6y509lrbspwv231a8nh9bw-python3.14-azure-mgmt-batch-19.0.0 \
  /nix/store/65mygmwynvw9k5df3c2scibyf6mrcshp-python3.13-azure-mgmt-batch-19.0.0-dist \
  /nix/store/7ka3zx5sik01z18xm2mbmiy8sjcsywm6-python3.14-azure-mgmt-batch-19.0.0-dist
```
---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- azure-mcp
- aks-mcp-server
- azure-cli
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 2 packages built:

- python314Packages.azure-mgmt-batch
- python313Packages.azure-mgmt-batch

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- aks-mcp-server
- azure-cli
- azure-mcp

  :white_check_mark: 2 packages built:

- python314Packages.azure-mgmt-batch
- python313Packages.azure-mgmt-batch

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 4 packages marked as broken and skipped:

- aks-mcp-server
- azure-cli
- azure-mcp
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 2 packages built:

- python313Packages.azure-mgmt-batch
- python314Packages.azure-mgmt-batch
