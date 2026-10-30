From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-mgmt-cosmosdb: 10.0.0 -> 10.1.0
Date: Fri, 30 Oct 2026 23:31:16 +0000
Message-ID: <538920.c6535722147@nixpkgs.nixlore.dev>
In-Reply-To: <538920@nixpkgs.nixlore.dev>
References: <538920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538920#issuecomment-6535722147
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 538920 --eval local`
Commit: [`a6ca1b2be67e492f2c0811db980a435e299f6ca4`](https://github.com/NixOS/nixpkgs/commit/a6ca1b2be67e492f2c0811db980a435e299f6ca4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a6ca1b2be67e492f2c0811db980a435e299f6ca4..pull/538920/head))
Merge: [`0394a53251d7d464bb9ff95de9205e8c6b487cb1`](https://github.com/NixOS/nixpkgs/commit/0394a53251d7d464bb9ff95de9205e8c6b487cb1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41138652942/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n7abk94zmsdkwv8gbipzpx9qxmfwbl29-python3.13-azure-mgmt-cosmosdb-10.0.0 \
  /nix/store/0n292i774km8i5qblghfg9spmv18p57n-python3.14-azure-mgmt-cosmosdb-10.0.0-dist \
  /nix/store/4zs1cl3cfgak1zcckbqlbnwqy7vr6ca6-prowler-5.47.0 \
  /nix/store/3cksgrgzgnv903yi15k4qqg0krbkzm0y-python3.13-azure-mgmt-cosmosdb-10.0.0-dist \
  /nix/store/axbnsv1zafv8g03jr3bpdj1v33q9x4rl-prowler-5.47.0-dist \
  /nix/store/9vbsfydb75kwk8cmirwz4y77xxz2wii1-python3.14-azure-mgmt-cosmosdb-10.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k3ypd7yc0idfgz6mmcik1d2xvqmlpc6n-prowler-5.47.0 \
  /nix/store/2311hmmhy21pg6i67m3a555mil5jc008-prowler-5.47.0-dist \
  /nix/store/wjfa9bn2bwrzla0z7ny0n34h3d1kpp74-python3.14-azure-mgmt-cosmosdb-10.0.0 \
  /nix/store/28k8pw44bf7p45w7zh67fj8ziynkf3hz-python3.13-azure-mgmt-cosmosdb-10.0.0-dist \
  /nix/store/hi7amjrcnpblvc8vn29b9g224msvlxnr-python3.13-azure-mgmt-cosmosdb-10.0.0 \
  /nix/store/l4bibnj2h2908wa4sigz93khfyrp7f0w-python3.14-azure-mgmt-cosmosdb-10.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5mkfzgy8gjc3g1azlhwvjqlr1zyrb46h-python3.14-azure-mgmt-cosmosdb-10.0.0-dist \
  /nix/store/ba4gyb3ki82lfz0ccy2pnfl3qjdqk1y0-prowler-5.47.0-dist \
  /nix/store/g6c38srrd9cd042f9f36d342jlynnjy1-python3.13-azure-mgmt-cosmosdb-10.0.0-dist \
  /nix/store/2c2zc15n85i7smjaixsalipkgxgybcd9-prowler-5.47.0 \
  /nix/store/dwf5wakq0gxbxz8rdlvjq9nhp9vxvgsi-python3.13-azure-mgmt-cosmosdb-10.0.0 \
  /nix/store/7575k9lzri39sm75hjy8jl2kig5565sf-python3.14-azure-mgmt-cosmosdb-10.0.0
```
---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- azure-mcp
- aks-mcp-server
- azure-cli
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 3 packages built:

- python314Packages.azure-mgmt-cosmosdb
- python313Packages.azure-mgmt-cosmosdb
- prowler

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- azure-cli
- aks-mcp-server
- azure-mcp

  :white_check_mark: 3 packages built:

- python314Packages.azure-mgmt-cosmosdb
- python313Packages.azure-mgmt-cosmosdb
- prowler

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 4 packages marked as broken and skipped:

- aks-mcp-server
- azure-cli
- azure-mcp
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 3 packages built:

- prowler
- python313Packages.azure-mgmt-cosmosdb
- python314Packages.azure-mgmt-cosmosdb
