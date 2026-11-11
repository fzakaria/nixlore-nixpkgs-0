From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perses: 0.54.0 -> 0.55.1
Date: Wed, 11 Nov 2026 13:18:30 +0000
Message-ID: <585687.c6796887382@nixpkgs.nixlore.dev>
In-Reply-To: <585687@nixpkgs.nixlore.dev>
References: <585687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585687#issuecomment-6796887382
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585687`
Commit: [`687e24088a59d219787ea326f66e54494c6702cd`](https://github.com/NixOS/nixpkgs/commit/687e24088a59d219787ea326f66e54494c6702cd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/687e24088a59d219787ea326f66e54494c6702cd..pull/585687/head))
Merge: [`4fd14799fadd15ab729f87a66a68b10dde443335`](https://github.com/NixOS/nixpkgs/commit/4fd14799fadd15ab729f87a66a68b10dde443335)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43025138774/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c9cy52qwpy6ph3zlak0qasdxk460mzpd-perses-0.55.1 \
  /nix/store/zj7jsswphpk6gw8vls4lggmyh899yzh7-perses-0.55.1-cue
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l7iyxaz55vd0lwy044snzsf8h8y3vjyj-perses-0.55.1-cue \
  /nix/store/mlcvm4pvlrkwmkqy60hh7ksf5m25a9nw-perses-0.55.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g7z137gm764krzkm0bc1p55b5aqk55an-perses-0.55.1-cue \
  /nix/store/ym7rp17zxkkvgm6570zz2fxhv819b5jd-perses-0.55.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- perses

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- perses

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- perses
