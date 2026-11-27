From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.kaggle: 2.2.4 -> 2.2.5
Date: Fri, 27 Nov 2026 23:02:47 +0000
Message-ID: <594203.c7229826980@nixpkgs.nixlore.dev>
In-Reply-To: <594203@nixpkgs.nixlore.dev>
References: <594203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594203#issuecomment-7229826980
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594203`
Commit: [`f166e8ab6186c23abeb40b38fc1ffead90b78c1c`](https://github.com/NixOS/nixpkgs/commit/f166e8ab6186c23abeb40b38fc1ffead90b78c1c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f166e8ab6186c23abeb40b38fc1ffead90b78c1c..pull/594203/head))
Merge: [`c116d57d5a90829304cc8a1840b67aa6538a53ef`](https://github.com/NixOS/nixpkgs/commit/c116d57d5a90829304cc8a1840b67aa6538a53ef)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46079210608/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7z6ps5vccc1d0j7jhbs06r7i40zhlbjx-python3.14-kaggle-2.2.5 \
  /nix/store/b0ys2q8mj5v5vlwbn14la6ypw1j6ivrc-python3.14-kaggle-2.2.5 \
  /nix/store/x4fbirm0913nl74mrh437axmmpnzqc16-python3.13-kaggle-2.2.5 \
  /nix/store/kvsxh8i3lk0nk18lzcsl72hlqs530x6p-python3.14-kaggle-2.2.5-dist \
  /nix/store/3b9iih9dw9l7zyzl4f4npq0gn63ybnx7-python3.13-kaggle-2.2.5-dist \
  /nix/store/f9dnqqgfhw5wsf4010p16h67rxy79n5p-python3.14-kaggle-2.2.5-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j4d5mv8m5nymgk5gfpfwvhv6x1g60kib-python3.13-kaggle-2.2.5 \
  /nix/store/iznrh3prb3sv5ilbda24y674331jz7ff-python3.14-kaggle-2.2.5 \
  /nix/store/ys2dfdyj2b0k0f6vrdf9rswsx445636p-python3.14-kaggle-2.2.5 \
  /nix/store/fi8g9wn68g55x8v7928qlz95412vq0s3-python3.14-kaggle-2.2.5-dist \
  /nix/store/3spmqf5c71jbzh3c94fxx3ac1vcrjcg2-python3.13-kaggle-2.2.5-dist \
  /nix/store/wjpzliiqankhlq6bnlkmdmx7r34anqfr-python3.14-kaggle-2.2.5-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/amk2hy9dfrx75rc16yqgmipqkf7jc4gj-python3.13-kaggle-2.2.5-dist \
  /nix/store/irjl1yq18l88syhzgza9ijpgz5ykv7s1-python3.13-kaggle-2.2.5 \
  /nix/store/zylyyfs97zx7a394iayg6glxmiyazzk7-python3.14-kaggle-2.2.5-dist \
  /nix/store/sxlbb8w0qfv7wciyxaqfzvzk0qpkcn9n-python3.14-kaggle-2.2.5 \
  /nix/store/q1lcv8w23jidy3ragcvg7lmcchgnj52f-python3.14-kaggle-2.2.5 \
  /nix/store/qg6yml4zhjap2dkd33s5zlcs51z3f8c8-python3.14-kaggle-2.2.5-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- kaggle
- python313Packages.kaggle
- python314Packages.kaggle

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- kaggle
- python313Packages.kaggle
- python314Packages.kaggle

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- kaggle
- python313Packages.kaggle
- python314Packages.kaggle
