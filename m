From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyrad: 2.5.4 -> 2.6.0
Date: Fri, 30 Oct 2026 07:21:22 +0000
Message-ID: <580129.c6517266903@nixpkgs.nixlore.dev>
In-Reply-To: <580129@nixpkgs.nixlore.dev>
References: <580129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580129#issuecomment-6517266903
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580129`
Commit: [`8ac8a80a084246bd8680691053566f3c2fcd2582`](https://github.com/NixOS/nixpkgs/commit/8ac8a80a084246bd8680691053566f3c2fcd2582) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8ac8a80a084246bd8680691053566f3c2fcd2582..pull/580129/head))
Merge: [`6e27913223f49d2f4c02a8e1582928dfdf815bcf`](https://github.com/NixOS/nixpkgs/commit/6e27913223f49d2f4c02a8e1582928dfdf815bcf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41019061875/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/53nbkwprizf1a8anm1yqdfjzs33pwb3x-python3.14-pyrad-2.6.0-doc \
  /nix/store/1x7gjbx1z8i0i8rkaf2m8qizd67ybj18-python3.14-pyrad-2.6.0-dist \
  /nix/store/0x9ggb6sfw4s9v84sb0kq8l14gdq91hg-python3.13-pyrad-2.6.0-doc \
  /nix/store/hzipkpj91k4464p4aqq2m4jqma4bbxl2-python3.13-pyrad-2.6.0-dist \
  /nix/store/fd3ap149gw0rblaplxx2v3n4d4f7j53n-python3.13-pyrad-2.6.0 \
  /nix/store/129dg1fsm13pb737pr6wbiz9s26wdm9j-python3.14-pyrad-2.6.0 \
  /nix/store/vkdbypkmrl2hij0c4al2rx61br89smlc-authentik-2026.5.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sjgi0r3lcpv3d9zfn8zd3mdjsdh3920i-authentik-2026.5.6 \
  /nix/store/pnmisagb8skqmh19k7mqwc3f873bqn4v-python3.14-pyrad-2.6.0-doc \
  /nix/store/nrbpz0blvb5vinbxnbkn9xjzaf8pxzw3-python3.14-pyrad-2.6.0-dist \
  /nix/store/wk5d61arkaixjbw69a7bhzvpsdwvrxcg-python3.14-pyrad-2.6.0 \
  /nix/store/rbnqzb56ascw1mwz6kq40d98w907mkn6-python3.13-pyrad-2.6.0-doc \
  /nix/store/nz5v74z021wvx9bylni3l2b5js9ji95d-python3.13-pyrad-2.6.0-dist \
  /nix/store/9fah59kv2far0m49wazk8jcjp9m7r7hb-python3.13-pyrad-2.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.pyrad
- python313Packages.pyrad
- authentik

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.pyrad
- python313Packages.pyrad
- authentik

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.pyrad
- python314Packages.pyrad
