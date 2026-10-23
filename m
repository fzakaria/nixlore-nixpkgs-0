From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-mgmt-eventhub: 11.2.0 -> 12.0.0
Date: Fri, 23 Oct 2026 14:44:09 +0000
Message-ID: <548148.c6367561030@nixpkgs.nixlore.dev>
In-Reply-To: <548148@nixpkgs.nixlore.dev>
References: <548148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548148#issuecomment-6367561030
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 548148`
Commit: [`eeafa95cd421899eaa5020eba98800ac553c7399`](https://github.com/NixOS/nixpkgs/commit/eeafa95cd421899eaa5020eba98800ac553c7399) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eeafa95cd421899eaa5020eba98800ac553c7399..pull/548148/head))
Merge: [`72a7237a333a41aca39868d23e36a98cf2221b51`](https://github.com/NixOS/nixpkgs/commit/72a7237a333a41aca39868d23e36a98cf2221b51)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39968101844/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/502m5lm9qpxnldidsnk46l3nxmh977x6-python3.13-azure-mgmt-eventhub-12.0.0-dist \
  /nix/store/8m0adxdpdfmn9cjqlszz3kq9cjj1f5c4-python3.13-azure-mgmt-eventhub-12.0.0 \
  /nix/store/6mjncrigqvh5djb429khfhp8mmwml27j-python3.14-azure-mgmt-eventhub-12.0.0 \
  /nix/store/bizi6x53byq9bi105h47a1qxaldvyfvz-python3.14-azure-mgmt-eventhub-12.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c8i6xscjpccx7l8sv63qpqzgpcl6n6sg-python3.13-azure-mgmt-eventhub-12.0.0-dist \
  /nix/store/7r1m6m7kgzg35iar6mknah175r883h7i-python3.13-azure-mgmt-eventhub-12.0.0 \
  /nix/store/sxgr61zlp3hd75005badcwpshg97vgb2-python3.14-azure-mgmt-eventhub-12.0.0 \
  /nix/store/5jxl2sn6dmyvjz6bwjh9kdbkr9csr435-python3.14-azure-mgmt-eventhub-12.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7ff6sbjwfshjymxpsfjkb4ricwvw1crq-python3.13-azure-mgmt-eventhub-12.0.0-dist \
  /nix/store/dl1z239jc41dqm23q4bsa9jqd9jc6jbh-python3.13-azure-mgmt-eventhub-12.0.0 \
  /nix/store/zqsy4va20asrk38rvxh10n24fk84h9kv-python3.14-azure-mgmt-eventhub-12.0.0-dist \
  /nix/store/3g04p38f3q8yb5xv16prir0jjp4sx2fv-python3.14-azure-mgmt-eventhub-12.0.0
```
---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- aks-mcp-server
- azure-mcp
- azure-cli
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 2 packages built:

- python314Packages.azure-mgmt-eventhub
- python313Packages.azure-mgmt-eventhub

---
### `aarch64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- azure-cli
- azure-mcp
- aks-mcp-server

  :white_check_mark: 2 packages built:

- python314Packages.azure-mgmt-eventhub
- python313Packages.azure-mgmt-eventhub

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 4 packages marked as broken and skipped:

- aks-mcp-server
- azure-cli
- azure-mcp
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 2 packages built:

- python313Packages.azure-mgmt-eventhub
- python314Packages.azure-mgmt-eventhub
