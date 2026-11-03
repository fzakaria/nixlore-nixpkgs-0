From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lean-lsp-mcp: 0.31.0 -> 0.33.0
Date: Tue, 03 Nov 2026 06:38:03 +0000
Message-ID: <582117.c6597177306@nixpkgs.nixlore.dev>
In-Reply-To: <582117@nixpkgs.nixlore.dev>
References: <582117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582117#issuecomment-6597177306
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582117`
Commit: [`078a283fe0662053a2d82fe5351cf6cb75fc1a37`](https://github.com/NixOS/nixpkgs/commit/078a283fe0662053a2d82fe5351cf6cb75fc1a37) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/078a283fe0662053a2d82fe5351cf6cb75fc1a37..pull/582117/head))
Merge: [`12d50edf4d61daebb06b12cfb0078f57fdcd944e`](https://github.com/NixOS/nixpkgs/commit/12d50edf4d61daebb06b12cfb0078f57fdcd944e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41589729427/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/70pnb830d9i8klrx112j8mr4s448w9nc-lean-lsp-mcp-0.32.0-dist \
  /nix/store/0dp5hkdkfzn8wmcp81lcxcvxwcjz0q1z-lean-lsp-mcp-0.32.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v5bwy56g7q5wbk4g6k3gfikn9ncm1n7x-lean-lsp-mcp-0.32.0-dist \
  /nix/store/nzk61q9frkxs2cag1sw1x96aa8595spv-lean-lsp-mcp-0.32.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xrxp23a889zgsp0g0yfa76kfb3g6mb8r-lean-lsp-mcp-0.32.0 \
  /nix/store/xxwz9ldzgqi80kk50rlimzkakm88c4z5-lean-lsp-mcp-0.32.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lean-lsp-mcp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lean-lsp-mcp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lean-lsp-mcp
