From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tank-utility: 1.5.1 -> 1.5.3
Date: Mon, 19 Oct 2026 10:36:25 +0000
Message-ID: <575802.c6265255775@nixpkgs.nixlore.dev>
In-Reply-To: <575802@nixpkgs.nixlore.dev>
References: <575802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575802#issuecomment-6265255775
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575802`
Commit: [`387118a59e357d9e576c710edf20621ef4bafc8f`](https://github.com/NixOS/nixpkgs/commit/387118a59e357d9e576c710edf20621ef4bafc8f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/387118a59e357d9e576c710edf20621ef4bafc8f..pull/575802/head))
Merge: [`89d5ab46d921eceee32dd2082ede64538a4f4a16`](https://github.com/NixOS/nixpkgs/commit/89d5ab46d921eceee32dd2082ede64538a4f4a16)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39237784446/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gr71wnwq2daz6xnfzdyq69r8xy2fgdqn-python3.13-tank-utility-1.5.3 \
  /nix/store/97mr8kg43kc5q80dmzsy75idsd7dqp7q-python3.14-tank-utility-1.5.3-dist \
  /nix/store/x1338rdzcd3wnlz1d0g0hw59yhw7iygi-python3.14-tank-utility-1.5.3 \
  /nix/store/bklj1f4jnncicm3rycdwdl64xn6j9i4q-python3.13-tank-utility-1.5.3-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f66hgiplni8grhvqx5n264pckmlkrazz-python3.13-tank-utility-1.5.3 \
  /nix/store/d2fmjwy47gjg4g692nqnf7rzclgd3pxp-python3.14-tank-utility-1.5.3 \
  /nix/store/h6a9w1mkdpg5w1v84d0v0wdh7sg827c6-python3.13-tank-utility-1.5.3-dist \
  /nix/store/5mx82bmryg2qwka4mrnbim21dp77nikk-python3.14-tank-utility-1.5.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dwcmh8zymgnp559hx1815386qrrnchf2-python3.13-tank-utility-1.5.3-dist \
  /nix/store/gyr7a14v9g8v5cgc5xb0ayjr2krwbs32-python3.14-tank-utility-1.5.3 \
  /nix/store/lq0ssx20fc98wbpy6hssbbwmrhw61p3l-python3.14-tank-utility-1.5.3-dist \
  /nix/store/h305mzf77wrpkgrbyhxgwl5rwhy23xw9-python3.13-tank-utility-1.5.3
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.tank-utility
- python313Packages.tank-utility

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.tank-utility
- python313Packages.tank-utility

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.tank-utility
- python314Packages.tank-utility
