From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.awslambdaric: 4.1.0 -> 4.2.3
Date: Tue, 03 Nov 2026 07:11:14 +0000
Message-ID: <572248.c6597664629@nixpkgs.nixlore.dev>
In-Reply-To: <572248@nixpkgs.nixlore.dev>
References: <572248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572248#issuecomment-6597664629
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 572248`
Commit: [`ff3df16823914df6ccd362195c74923b6f2824c6`](https://github.com/NixOS/nixpkgs/commit/ff3df16823914df6ccd362195c74923b6f2824c6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ff3df16823914df6ccd362195c74923b6f2824c6..pull/572248/head))
Merge: [`950b647e8da80ba908c51e612917677e23d8795b`](https://github.com/NixOS/nixpkgs/commit/950b647e8da80ba908c51e612917677e23d8795b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41594091563/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wplgjdll91s51hfxl4wcy4gg2cm37l3k-python3.13-awslambdaric-4.2.3-dist \
  /nix/store/vivs392d72in9nh9l3g32j1yb2m55yf6-python3.14-awslambdaric-4.2.3-dist \
  /nix/store/qd06kwcxcclgsmnvlxz0f2p3afg4820r-python3.13-awslambdaric-4.2.3 \
  /nix/store/lq4j4w2fqvd2qckfssvvm0sanxm5ikb4-python3.14-awslambdaric-4.2.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p6aw4wq9brjjnb4asy4ighljjv6r8yxr-python3.13-awslambdaric-4.2.3 \
  /nix/store/fva8pypi54yiqyw5yiq6siasw13b27ay-python3.13-awslambdaric-4.2.3-dist \
  /nix/store/9b4pfh52likq0s5rd8h5zdl7ywyfnqlf-python3.14-awslambdaric-4.2.3 \
  /nix/store/brj33hnsc25s6gf5zfmlzmm3q5z5f35d-python3.14-awslambdaric-4.2.3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.awslambdaric
- python314Packages.awslambdaric

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.awslambdaric
- python314Packages.awslambdaric
