From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-mgmt-iothub: 4.0.0 -> 5.0.0
Date: Thu, 26 Nov 2026 01:23:30 +0000
Message-ID: <593333.c7179725992@nixpkgs.nixlore.dev>
In-Reply-To: <593333@nixpkgs.nixlore.dev>
References: <593333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593333#issuecomment-7179725992
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593333`
Commit: [`9da519352730f0fecd4245d6c5dcb2701b255256`](https://github.com/NixOS/nixpkgs/commit/9da519352730f0fecd4245d6c5dcb2701b255256) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9da519352730f0fecd4245d6c5dcb2701b255256..pull/593333/head))
Merge: [`2325957e6f4a8adbfab92a12e0e572330ecf60e1`](https://github.com/NixOS/nixpkgs/commit/2325957e6f4a8adbfab92a12e0e572330ecf60e1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45734823368/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1qb4bkpchzfhkr61zbgmm2mqji2p6h29-vscode-extension-ms-azuretools-vscode-bicep-0.48.1 \
  /nix/store/z19pnw4cnic5wg4mhkkirqbbck57m1fw-python3.13-azure-mgmt-iothub-5.0.0-dist \
  /nix/store/si0wn69r5cil1sarh4f3xiy4gwxs7jqc-python3.14-azure-cli-2.91.0-dist \
  /nix/store/wgn6pabdzc09j7ns0lqphadlcc7z3lyv-azure-mcp-3.0.0-beta.33 \
  /nix/store/kd432kj49zwl4w736wsndybvcap9jcjp-python3.14-azure-mgmt-iothub-5.0.0 \
  /nix/store/5f4pywvnwgjnk879xxbn54phqwgzfgy7-python3.14-azure-mgmt-iothub-5.0.0-dist \
  /nix/store/khc14qgh3m0p9xcsygrg3y6qxy6n7xid-python3.14-azure-cli-2.91.0 \
  /nix/store/cr63r2rs6yyni8aj8m1gaari0sa2qiri-python3.13-azure-mgmt-iothub-5.0.0 \
  /nix/store/8sv4fwrpb456b2f5h0fxyfhlqyywj8j7-aks-mcp-server-0.0.20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h71i78wcbkq0gm7nif0i2z66wnkqral2-python3.14-azure-cli-2.91.0-dist \
  /nix/store/5zsfxcmaiv817ch76qx7fw3hj61v4nkb-python3.14-azure-mgmt-iothub-5.0.0 \
  /nix/store/an0ndbwjzcfbjz5qhc5nsa8p6i83jz4v-python3.13-azure-mgmt-iothub-5.0.0 \
  /nix/store/5fw1k1929m3hjqkmk3q1r02z79qp9am5-azure-mcp-3.0.0-beta.33 \
  /nix/store/0ssvnvpv8x7m9739mgx7gbmzj9qy14iw-python3.13-azure-mgmt-iothub-5.0.0-dist \
  /nix/store/bbc28qqkrayyam1m2i649y8xazgnsvbz-aks-mcp-server-0.0.20 \
  /nix/store/c4f1r7459x527vd84j30xhcbn2hmhngp-python3.14-azure-mgmt-iothub-5.0.0-dist \
  /nix/store/rg76mn52yvd03fwhkx461w7qisj87zwp-python3.14-azure-cli-2.91.0
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- azure-cli
- azure-mcp
- python314Packages.azure-mgmt-iothub
- aks-mcp-server
- python313Packages.azure-mgmt-iothub
- vscode-extensions.ms-azuretools.vscode-bicep

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- azure-cli
- azure-mcp
- aks-mcp-server
- python314Packages.azure-mgmt-iothub
- python313Packages.azure-mgmt-iothub

---
### `aarch64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- aks-mcp-server
- azure-cli
- azure-mcp
- python313Packages.azure-mgmt-iothub
- python314Packages.azure-mgmt-iothub
- vscode-extensions.ms-azuretools.vscode-bicep
