From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.azure-keyvault-secrets: 4.11.1 -> 4.12.0
Date: Fri, 06 Nov 2026 10:39:28 +0000
Message-ID: <511633.c6682918722@nixpkgs.nixlore.dev>
In-Reply-To: <511633@nixpkgs.nixlore.dev>
References: <511633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511633#issuecomment-6682918722
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 511633`
Commit: [`d55a28defc074acda71ad72036f444fdc970ae5d`](https://github.com/NixOS/nixpkgs/commit/d55a28defc074acda71ad72036f444fdc970ae5d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d55a28defc074acda71ad72036f444fdc970ae5d..pull/511633/head))
Merge: [`1a384420be407021da75c77466fc7b21615f21dc`](https://github.com/NixOS/nixpkgs/commit/1a384420be407021da75c77466fc7b21615f21dc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42191979532/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cldjkb1pz927kccdfs0lknmwwmcr3y73-vscode-extension-ms-azuretools-vscode-bicep-0.48.1 \
  /nix/store/jc2kfdqmrznxsh78v43xqhsr3bd42n6f-python3.14-azure-keyvault-4.2.0 \
  /nix/store/f7bmzp835p78nja9ar239l9kwmcn743i-python3.14-azure-cli-2.91.0-dist \
  /nix/store/pclgswgpjbvmwkbvj00vaqk2xyhyv381-python3.14-azure-cli-2.91.0 \
  /nix/store/3dicwfjxxs5aby0hi2x9vwk5h6kc7mbg-python3.13-azure-keyvault-4.2.0-dist \
  /nix/store/ysbrvdzaaf6gihq6sxhk7rn3fzmbf2k0-python3.14-litellm-1.108.0-dist \
  /nix/store/7hxr78675v2zhhfymh2zvjskvxachmq5-python3.14-azure-keyvault-4.2.0-dist \
  /nix/store/9nvg6w6ca8c7kr18bnws8q313cl187ai-python3.13-azure-keyvault-secrets-4.12.0-dist \
  /nix/store/rpcnqxlpymlvhsqxz79rarzi8k0y1rka-python3.14-azure-keyvault-secrets-4.12.0 \
  /nix/store/zrg3gxdigvk0394r3aw71y990fn74lg0-python3.14-litellm-1.108.0 \
  /nix/store/ybd39isq9zccnnbybjsk58cgsqylrv6w-azure-mcp-3.0.0-beta.33 \
  /nix/store/bngvc0df800dkf63lj0xia6hkx3kvj3a-aks-mcp-server-0.0.20 \
  /nix/store/73130bm00sddys86zcjf8fpjwnbbd9xm-python3.13-azure-keyvault-secrets-4.12.0 \
  /nix/store/bcq3f44ydlg2a81v3y4z4sbbpjvybrz1-python3.13-azure-keyvault-4.2.0 \
  /nix/store/ddzv7g51cdv3bh0ic4a7rba3s6sgs5y6-azurefox-1.5.0 \
  /nix/store/4zz73kna28fdz8vsp6fp7kbzmrz9kq2b-python3.14-azure-keyvault-secrets-4.12.0-dist \
  /nix/store/ch366zpxhajpnq3lvyp7f4ivy43yqnyq-azurefox-1.5.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/asgyqjh1f403h35zcwrbq93q6gfnw7cn-python3.14-litellm-1.108.0 \
  /nix/store/9ddfsmp77p7xsmazvzbhrf96vf8hgkfz-python3.14-litellm-1.108.0-dist \
  /nix/store/c9r9a0g898sp5rrib4l6frpksj4jjhn5-azure-mcp-3.0.0-beta.33 \
  /nix/store/2yxrbfqawbka7lrxipqp5w2rw6j00hsy-python3.13-azure-keyvault-secrets-4.12.0-dist \
  /nix/store/xw6jzwq0n717fqbcyq34ggva3vg1ci3l-azurefox-1.5.0 \
  /nix/store/7q2zl3yah1rcci1qnknnkchgwcmrl5w4-python3.13-azure-keyvault-4.2.0 \
  /nix/store/hg2nb3fwswz7dgaa60whhlxrqqgh57kh-aks-mcp-server-0.0.20 \
  /nix/store/m3risxwxdy2dy561ccngdcv9p6r4nyjh-python3.14-azure-keyvault-4.2.0 \
  /nix/store/zvy187gd7ampdfc7i33l9byl6k1xki4w-python3.14-azure-keyvault-secrets-4.12.0-dist \
  /nix/store/4z2c5j47s2lrjvzkz2ar05kr8dv9shv9-python3.14-azure-keyvault-secrets-4.12.0 \
  /nix/store/4ppw64skf6smybmb0ayrmp8nvgnqcdhc-python3.14-azure-cli-2.91.0-dist \
  /nix/store/3g2r366jgwqaj4p6vvrvd1m4593102k4-azurefox-1.5.0-dist \
  /nix/store/xqfdgcavsxlvr3x98x9105r6lhffkv4h-python3.14-azure-keyvault-4.2.0-dist \
  /nix/store/bkf7clnmnqi24z1zg9ywcd9gaxyyij29-python3.13-azure-keyvault-secrets-4.12.0 \
  /nix/store/ald5f35sp5fjv2zbh10jgvhq429hygzp-python3.13-azure-keyvault-4.2.0-dist \
  /nix/store/08r2fk20c84sb7wgm8j94w9x2ky6sm82-python3.14-azure-cli-2.91.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gammf88qri22z9k4clk61sx69d5ld2l0-python3.13-azure-keyvault-secrets-4.12.0-dist \
  /nix/store/sh0hx0simx6hrdqxpac1b1p7iv92yc99-python3.13-azure-keyvault-secrets-4.12.0 \
  /nix/store/1alfry6f693l3cg6mvx4dgc2daa19kr0-python3.14-azure-keyvault-secrets-4.12.0-dist \
  /nix/store/s3rxb6j49zwq794cbqpbn7w41hqcdvbi-python3.13-azure-keyvault-4.2.0 \
  /nix/store/1kvnrm08q82azg2y5z8n33714im9899v-python3.13-azure-keyvault-4.2.0-dist \
  /nix/store/3qza3scm1wa6fj1ri1pkcz1d61ss7q9d-python3.14-azure-keyvault-secrets-4.12.0
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.msticpy
- python313Packages.msticpy

  :white_check_mark: 10 packages built:

- azure-cli
- azure-mcp
- aks-mcp-server
- azurefox
- litellm
- python313Packages.azure-keyvault-secrets
- python313Packages.azure-keyvault
- python314Packages.azure-keyvault
- python314Packages.azure-keyvault-secrets
- vscode-extensions.ms-azuretools.vscode-bicep

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.msticpy
- python313Packages.msticpy

  :white_check_mark: 9 packages built:

- azure-cli
- azure-mcp
- aks-mcp-server
- azurefox
- python313Packages.azure-keyvault-secrets
- python313Packages.azure-keyvault
- python314Packages.azure-keyvault
- python314Packages.azure-keyvault-secrets
- litellm

---
### `aarch64-darwin` (sandbox = true)

  :x: 9 packages failed to build:

- aks-mcp-server
- azure-cli
- azure-mcp
- azurefox
- litellm
- python313Packages.msticpy
- python314Packages.azure-keyvault
- python314Packages.msticpy
- vscode-extensions.ms-azuretools.vscode-bicep

  :white_check_mark: 3 packages built:

- python313Packages.azure-keyvault
- python313Packages.azure-keyvault-secrets
- python314Packages.azure-keyvault-secrets
