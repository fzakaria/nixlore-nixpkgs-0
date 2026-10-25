From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-keyvault-administration: 4.8.0b2 -> 4.8.0
Date: Sun, 25 Oct 2026 05:32:38 +0000
Message-ID: <551821.c6393952297@nixpkgs.nixlore.dev>
In-Reply-To: <551821@nixpkgs.nixlore.dev>
References: <551821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551821#issuecomment-6393952297
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 551821`
Commit: [`dac8dfddfa6b71f9cf6c07cc0e42a3e63e13402f`](https://github.com/NixOS/nixpkgs/commit/dac8dfddfa6b71f9cf6c07cc0e42a3e63e13402f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dac8dfddfa6b71f9cf6c07cc0e42a3e63e13402f..pull/551821/head))
Merge: [`810f566d9033c323d2d2bc6231ad7d70b8ad3028`](https://github.com/NixOS/nixpkgs/commit/810f566d9033c323d2d2bc6231ad7d70b8ad3028)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40165726924/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/747cc4q491zd6sli5xrbgdm217pdcnf8-python3.13-azure-keyvault-administration-4.7.2 \
  /nix/store/lxiz9jkdyl2crczak0jff1dmlsa11v69-python3.14-azure-keyvault-administration-4.7.2-dist \
  /nix/store/bc98hcp40s8aid63s3vmspacnw93bzk9-python3.13-azure-keyvault-administration-4.7.2-dist \
  /nix/store/lcl23329dchbqrch0670qcnk12fw9bnr-python3.14-azure-keyvault-administration-4.7.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rs49lw7jg7l8887ax01vnwmrqap7zaxg-python3.14-azure-keyvault-administration-4.7.2 \
  /nix/store/73x5qlsy2lspdik7jjlg0y4c1s1s9i9x-python3.14-azure-keyvault-administration-4.7.2-dist \
  /nix/store/4i85l4vm3yd0lf82p530b7zr873xlwnk-python3.13-azure-keyvault-administration-4.7.2 \
  /nix/store/y55yy0jj8j1kks33i9x0jiq3ii0jf2mh-python3.13-azure-keyvault-administration-4.7.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wp370qf03hnr60yfzldiimmcwnv51dgs-python3.14-azure-keyvault-administration-4.7.2 \
  /nix/store/llapwr17lddnn89lv57q9h92m7922db9-python3.14-azure-keyvault-administration-4.7.2-dist \
  /nix/store/51pql4vpfl9sskmjcdmkka9877090dwi-python3.13-azure-keyvault-administration-4.7.2-dist \
  /nix/store/q5hc01k20msn9dvfwsxxz6a6knmxr5gy-python3.13-azure-keyvault-administration-4.7.2
```
---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- azure-cli
- azure-mcp
- aks-mcp-server
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 2 packages built:

- python314Packages.azure-keyvault-administration
- python313Packages.azure-keyvault-administration

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- aks-mcp-server
- azure-mcp
- azure-cli

  :white_check_mark: 2 packages built:

- python314Packages.azure-keyvault-administration
- python313Packages.azure-keyvault-administration

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 4 packages marked as broken and skipped:

- aks-mcp-server
- azure-cli
- azure-mcp
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 2 packages built:

- python313Packages.azure-keyvault-administration
- python314Packages.azure-keyvault-administration
