From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord: 1.0.161 -> 1.0.164
Date: Fri, 23 Oct 2026 22:20:47 +0000
Message-ID: <577742.c6375887515@nixpkgs.nixlore.dev>
In-Reply-To: <577742@nixpkgs.nixlore.dev>
References: <577742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577742#issuecomment-6375887515
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577742`
Commit: [`fed686e3822e793e7c86840030aa6b3c76b8c27b`](https://github.com/NixOS/nixpkgs/commit/fed686e3822e793e7c86840030aa6b3c76b8c27b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fed686e3822e793e7c86840030aa6b3c76b8c27b..pull/577742/head))
Merge: [`c0e41ea1071e3ec6512e1f7d7b725d74f6bbdded`](https://github.com/NixOS/nixpkgs/commit/c0e41ea1071e3ec6512e1f7d7b725d74f6bbdded)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40032386597/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vqn7pdhfy7ghdwfpbh6w7bha9kz0ap4i-discord-ptb-1.0.220 \
  /nix/store/5waw68fd4s8r5v2lhjd3l8wcg98828y8-discord-1.0.164 \
  /nix/store/j1qhxl67pffdx3n2gicphaq6p0g8gcn1-discord-canary-1.0.2301 \
  /nix/store/z8791580j16b10iybzy0c7qrchgjvvmc-discord-development-1.0.1017
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n8cywqrn1xbn8cwvbx0rniik9b0gk1k6-discord-0.0.418 \
  /nix/store/q9ybrqhcl9yy2za1g2gb1dijh6232cdi-discord-canary-0.0.1407 \
  /nix/store/sym1w60zrip5qhqcsg6ndh0rxgbx2b2b-discord-development-1.0.1027 \
  /nix/store/pnhp5wcap5g4ilisbmvrrfjhp28bsfwz-discord-ptb-0.0.266
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- discord-development
- discord-ptb
- discord-canary
- discord

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- discord
- discord-canary
- discord-development
- discord-ptb
