From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coc-json: 1.9.3 -> 1.9.19
Date: Fri, 23 Oct 2026 12:10:53 +0000
Message-ID: <552088.c6364563101@nixpkgs.nixlore.dev>
In-Reply-To: <552088@nixpkgs.nixlore.dev>
References: <552088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552088#issuecomment-6364563101
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 552088`
Commit: [`3fd758cae60c0e629a6e44f177bae5666c828e3a`](https://github.com/NixOS/nixpkgs/commit/3fd758cae60c0e629a6e44f177bae5666c828e3a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3fd758cae60c0e629a6e44f177bae5666c828e3a..pull/552088/head))
Merge: [`480ae23f38a260d641fa07f23306b8ffd4631bff`](https://github.com/NixOS/nixpkgs/commit/480ae23f38a260d641fa07f23306b8ffd4631bff)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39950840372/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lcjmcmlhd603lpvcknpwdxxw0gaq9bcg-coc-json-1.9.16 \
  /nix/store/72n7m8whcz5c0ns0cq6zrkvxvw5g6hv4-vimplugin-coc-json-1.9.16
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vqp55n0lxm2rfblfxdcxlg576rwbaxlr-vimplugin-coc-json-1.9.16 \
  /nix/store/gjqjm4wd6srv7rc1kss7l37r6pxrvn5g-coc-json-1.9.16
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p3msaz97zcspfqj3diln31abfl61d5iw-coc-json-1.9.16 \
  /nix/store/ds37pybv6j6fkplbywkmy3a26ppwwh1w-vimplugin-coc-json-1.9.16
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- vimPlugins.coc-json
- coc-json

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- vimPlugins.coc-json
- coc-json

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- coc-json
- vimPlugins.coc-json
