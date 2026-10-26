From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coc-json: 1.9.3 -> 1.9.19
Date: Mon, 26 Oct 2026 04:07:06 +0000
Message-ID: <552088.c6407988226@nixpkgs.nixlore.dev>
In-Reply-To: <552088@nixpkgs.nixlore.dev>
References: <552088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552088#issuecomment-6407988226
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 552088`
Commit: [`b76dbeb1824468aacecab17a27067026d1974bf9`](https://github.com/NixOS/nixpkgs/commit/b76dbeb1824468aacecab17a27067026d1974bf9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b76dbeb1824468aacecab17a27067026d1974bf9..pull/552088/head))
Merge: [`4498960801f86adc9e4205282c5b7ea990f9044f`](https://github.com/NixOS/nixpkgs/commit/4498960801f86adc9e4205282c5b7ea990f9044f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40267087442/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/68b21llk12rg7w78l0xim54abc1m094y-coc-json-1.9.17 \
  /nix/store/ljgr3v62nprc7hprf775h9xf0kzi4gvj-vimplugin-coc-json-1.9.17
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p0y5d809kwjmq1ipinj33n6zpni8g3hd-vimplugin-coc-json-1.9.17 \
  /nix/store/4w8j4js25irfawdd6pnzlz0qf27zxjh7-coc-json-1.9.17
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1s32fn5xsvr6nsiwgf3h6nmnddhgqnmy-coc-json-1.9.17 \
  /nix/store/87dg21bz7y1jq6rdcvrvpj8nh4b1h1cf-vimplugin-coc-json-1.9.17
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- coc-json
- vimPlugins.coc-json

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- coc-json
- vimPlugins.coc-json

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- coc-json
- vimPlugins.coc-json
