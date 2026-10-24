From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuxbox: 3.6.0 -> 3.7.0
Date: Sat, 24 Oct 2026 22:45:38 +0000
Message-ID: <578399.c6390492112@nixpkgs.nixlore.dev>
In-Reply-To: <578399@nixpkgs.nixlore.dev>
References: <578399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578399#issuecomment-6390492112
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578399`
Commit: [`fe9e7ee316dc0c90a6214667d71eeed3fb8ecc36`](https://github.com/NixOS/nixpkgs/commit/fe9e7ee316dc0c90a6214667d71eeed3fb8ecc36) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fe9e7ee316dc0c90a6214667d71eeed3fb8ecc36..pull/578399/head))
Merge: [`8e5e9863d25b664eb101078806499c9218aa7350`](https://github.com/NixOS/nixpkgs/commit/8e5e9863d25b664eb101078806499c9218aa7350)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40139758700/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pp9sd49dq1qk06f8lqf2vxjz0fjgbjvx-tuxbox-3.7.0-dist \
  /nix/store/nnaidq1xrlrydzcbhlx44fyhzmiral15-tuxbox-3.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3xjp5xyan88nmvdidhc2q3g8wa98kl6a-tuxbox-3.7.0-dist \
  /nix/store/wzncwni4wf7k5mh7jb6h145722mrrwrb-tuxbox-3.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tuxbox

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tuxbox
