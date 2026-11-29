From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jsonconversion: 1.2.1 -> 2.0.1
Date: Sun, 29 Nov 2026 06:27:54 +0000
Message-ID: <594836.c7251870202@nixpkgs.nixlore.dev>
In-Reply-To: <594836@nixpkgs.nixlore.dev>
References: <594836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594836#issuecomment-7251870202
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594836`
Commit: [`3d6d7e933385b6c051e8f1a55f5b28badb540c16`](https://github.com/NixOS/nixpkgs/commit/3d6d7e933385b6c051e8f1a55f5b28badb540c16) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3d6d7e933385b6c051e8f1a55f5b28badb540c16..pull/594836/head))
Merge: [`736d176623935b127c2a22eb9e36e2111ffee608`](https://github.com/NixOS/nixpkgs/commit/736d176623935b127c2a22eb9e36e2111ffee608)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46231656217/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sbqfjdk8nl9k6d3zxla7i25g0zxwgv7p-python3.14-amazon-ion-0.15.0-dist \
  /nix/store/b53mdjzllw6s76h8ysnns2c27gzfr1xj-python3.13-kestra-2.0.0-dist \
  /nix/store/jgmv580k6b5i0hs73l679iwlpr1niq8p-python3.13-amazon-ion-0.15.0 \
  /nix/store/cs667riz1r4cd8lwrcgl68wj51szhcdg-python3.13-kestra-2.0.0 \
  /nix/store/qr84pp07nc6a4zm6aywqp60zzriqkrq3-python3.14-jsonconversion-2.0.1 \
  /nix/store/rpzslw8z9a4vlv2k6g9rs98r8pn8l98w-python3.14-kestra-2.0.0 \
  /nix/store/idvxsdr5p6q3z0pjv3d6sd8s09f2wl3n-python3.13-amazon-ion-0.15.0-dist \
  /nix/store/g8fv6bmcm2bzr266i1rcb2nrrhjs6834-python3.13-jsonconversion-2.0.1-dist \
  /nix/store/pc0zjrqabz0k47bim4zyr6j2lv868qq8-python3.14-kestra-2.0.0-dist \
  /nix/store/7sqw9rwpbvk92x4xp76321jp8kq6bij6-python3.14-amazon-ion-0.15.0 \
  /nix/store/v1qsiksxg5y57q7z0c6k5h9z9m64qpyf-python3.13-jsonconversion-2.0.1 \
  /nix/store/p780b201wn50qv1wnk12gbcbbmqi1pry-python3.14-jsonconversion-2.0.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p9z2xfiyk7a5snna45dskxflxrhvngl3-python3.14-amazon-ion-0.15.0-dist \
  /nix/store/3g4cbhp2f87krgxs03x7m70jjn77vh4m-python3.13-amazon-ion-0.15.0-dist \
  /nix/store/nyz9kvr8p4vk7b5fhsk3d35kggb0azjy-python3.14-amazon-ion-0.15.0 \
  /nix/store/cq03cpnvhdwf0p1hnagvp3dqi22hv7pp-python3.14-kestra-2.0.0 \
  /nix/store/d81x18fp0kpax6jv9z8w8jxkmin98fim-python3.13-kestra-2.0.0-dist \
  /nix/store/psmrbwz8cj3b72fxsz46fq59yp9i8bsh-python3.13-amazon-ion-0.15.0 \
  /nix/store/fn2jalkj8h6naybgvsf1sjy6d2y27pbn-python3.13-jsonconversion-2.0.1-dist \
  /nix/store/956f5lpbwhm437909mbvbw7z5sbbca02-python3.13-jsonconversion-2.0.1 \
  /nix/store/3ckjdfhixs3hz3n410rwi1s1drw1x4fx-python3.14-jsonconversion-2.0.1-dist \
  /nix/store/wbkid3xc13bn5p6sfvg8iscibgsxjnsn-python3.13-kestra-2.0.0 \
  /nix/store/p1dz5d6s0avg5p2x3pkfwlr9387cxb5d-python3.14-kestra-2.0.0-dist \
  /nix/store/qnjikpgscmvpd4jnv2khf7xy2sq7abxd-python3.14-jsonconversion-2.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xfkg8qxy5fvw1y1nbg8g0abk8si9217q-python3.14-amazon-ion-0.15.0-dist \
  /nix/store/mkgwzyssbh8rq9whllm40qjn375rp0q3-python3.14-jsonconversion-2.0.1-dist \
  /nix/store/8klgd6h262b82fm3jxbcck5ngkfk96i4-python3.13-amazon-ion-0.15.0 \
  /nix/store/5lwp45q5ria0ibdsh0xv6sqjqwlxi1j1-python3.14-amazon-ion-0.15.0 \
  /nix/store/7aprdcvqpxc4vazs6rkrfl5ncnh56q5x-python3.14-jsonconversion-2.0.1 \
  /nix/store/0pj4k1id7zq9hllab5c00fv596wllsfg-python3.13-jsonconversion-2.0.1 \
  /nix/store/r2wa2zqkkiwydgmdhwvkvz6k7inawi8l-python3.13-jsonconversion-2.0.1-dist \
  /nix/store/bqb58pfdkdr83a5bdm456hpii4rky1sm-python3.13-amazon-ion-0.15.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.jsonconversion
- python313Packages.amazon-ion
- python313Packages.kestra
- python314Packages.jsonconversion
- python314Packages.amazon-ion
- python314Packages.kestra

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.jsonconversion
- python313Packages.kestra
- python313Packages.amazon-ion
- python314Packages.jsonconversion
- python314Packages.amazon-ion
- python314Packages.kestra

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.amazon-ion
- python313Packages.jsonconversion
- python314Packages.amazon-ion
- python314Packages.jsonconversion
