From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlfluff: 4.4.0 -> 4.5.0
Date: Tue, 03 Nov 2026 09:02:58 +0000
Message-ID: <581657.c6599522113@nixpkgs.nixlore.dev>
In-Reply-To: <581657@nixpkgs.nixlore.dev>
References: <581657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581657#issuecomment-6599522113
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581657`
Commit: [`7b6262197528e9db767a988268019de9e8812e69`](https://github.com/NixOS/nixpkgs/commit/7b6262197528e9db767a988268019de9e8812e69) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b6262197528e9db767a988268019de9e8812e69..pull/581657/head))
Merge: [`8cf5ae251752ebbb35be06f1e7f8aee36f80039f`](https://github.com/NixOS/nixpkgs/commit/8cf5ae251752ebbb35be06f1e7f8aee36f80039f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41604362272/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ywpgg5flsx8s0av9k4zmyflwbn3zdyhq-sqlfluff-4.5.0 \
  /nix/store/yqx402wwlfc8jcmzh0a6zjx07hwqngiz-sqlfluff-4.5.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1m5xiq8mi9f39xc3x0rlfyr4wb4w165k-sqlfluff-4.5.0-dist \
  /nix/store/8rq2gf4w8yjwzwcs0nvg6gz5l7gvqnmk-sqlfluff-4.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lbb67z112xbl59jfww40y3cb4fw38xcw-sqlfluff-4.5.0 \
  /nix/store/qcgc717p3l919mawqxab0j4vklmla362-sqlfluff-4.5.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sqlfluff

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sqlfluff

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sqlfluff
