From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt: 3008.3 -> 3008.5
Date: Tue, 03 Nov 2026 12:06:57 +0000
Message-ID: <579543.c6603361252@nixpkgs.nixlore.dev>
In-Reply-To: <579543@nixpkgs.nixlore.dev>
References: <579543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579543#issuecomment-6603361252
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579543`
Commit: [`4a52117b515b9c49be20d1f013e54f840186ee81`](https://github.com/NixOS/nixpkgs/commit/4a52117b515b9c49be20d1f013e54f840186ee81) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4a52117b515b9c49be20d1f013e54f840186ee81..pull/579543/head))
Merge: [`155daa2daa4d72c5003091aa6436c59983a11eea`](https://github.com/NixOS/nixpkgs/commit/155daa2daa4d72c5003091aa6436c59983a11eea)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41631965680/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9m24vmp5z482nsff4c9hmkikabqajn8q-python3.13-pyinfra-3.9.2 \
  /nix/store/d441x4iswkwc9c80f6m0qb63yqqn2fa7-python3.14-pyinfra-3.9.2 \
  /nix/store/d5vjhsfi7kwgchzhsp9bda394zhajdyl-python3.14-pyinfra-3.9.2-dist \
  /nix/store/y9vwyyyadj697v0ldk7p15kpgx82b0xl-python3.14-pytest-testinfra-10.2.2 \
  /nix/store/7wcqm9qfppchfpifgj69yvhb71b5qarb-python3.14-pyinfra-3.9.2 \
  /nix/store/m0ngvpb7qjcc8rxfansx0p54jjcxrdjz-python3.14-pyinfra-3.9.2-dist \
  /nix/store/c3fa3gqdbyykasdp0qsd60x91ff6n43d-python3.14-pytest-testinfra-10.2.2-dist \
  /nix/store/7kkqqiam7kdwxanhdjvsx8bvknp0pqwd-python3.13-pyinfra-3.9.2-dist \
  /nix/store/r5lp4488zili8zzfm6xfkqsqadrbsr7j-salt-3008.5 \
  /nix/store/98ib03bq30qwcb6zxbjxf05syfs1silc-python3.13-pytest-testinfra-10.2.2-dist \
  /nix/store/qbdfcb52b9pf6xa5cw7mvp1mrlxqqp55-python3.13-pytest-testinfra-10.2.2 \
  /nix/store/2vmyxcmmzjixc3dy1smhvj66qbnijsgp-salt-3008.5-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ji03infz93d12w963phm94anp1bbj4pb-python3.14-pytest-testinfra-10.2.2-dist \
  /nix/store/l93vybxzra03mhvcyjx1lqb3lhgng9h3-python3.14-pytest-testinfra-10.2.2 \
  /nix/store/pd8z4f6mm8s2h479z0ax2z2r01cg9gga-python3.14-pyinfra-3.9.2 \
  /nix/store/y346jisp67mgs97mvys0p18p35yz0zyc-python3.13-pyinfra-3.9.2 \
  /nix/store/2kl1nhcvq6s25hpp9ydvchhj8r1dg0h9-salt-3008.5 \
  /nix/store/3pa77m97m0pjfpcwk14rc18nalw7fqgg-salt-3008.5-dist \
  /nix/store/p9wyx69jl5k4fd7xzgpf5vlgfvs192x1-python3.13-pytest-testinfra-10.2.2-dist \
  /nix/store/yrs7yn3p1kgagzqivq3hq0nif53nnyjb-python3.14-pyinfra-3.9.2-dist \
  /nix/store/cg5jmj6674qrl18882d0dbzcmdf7v2m1-python3.13-pyinfra-3.9.2-dist \
  /nix/store/pjaxd1ijbbrybfwb8qw9k6ndqisa570y-python3.13-pytest-testinfra-10.2.2 \
  /nix/store/y2i4n608hi6ard8jl1ydb5l2a1mq4nsv-python3.14-pyinfra-3.9.2-dist \
  /nix/store/kqc2ja8dsbjxfifqrbvki24yshr992c0-python3.14-pyinfra-3.9.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ynyksz5x4r0x6hk278k8bwpsp8nxk0s3-python3.14-pytest-testinfra-10.2.2 \
  /nix/store/914r7022a4vn954b66zfahg1hmzv5kcp-salt-3008.5 \
  /nix/store/spgyrjikvsbjrs5cx4cnzf4q5q32q28p-python3.13-pytest-testinfra-10.2.2-dist \
  /nix/store/ychw5cmbcv1ipva0jvv1y5c732p0p6z9-python3.13-pytest-testinfra-10.2.2 \
  /nix/store/01mdxwifdf89vcg34p9rifa9h0rhi8dp-python3.14-pytest-testinfra-10.2.2-dist \
  /nix/store/rs8izwcimsmk53djbwz4iy9bp4fayi27-salt-3008.5-dist
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- pyinfra
- python314Packages.pyinfra
- python314Packages.pytest-testinfra
- salt
- python313Packages.pytest-testinfra
- python313Packages.pyinfra

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- pyinfra
- python314Packages.pyinfra
- python314Packages.pytest-testinfra
- salt
- python313Packages.pytest-testinfra
- python313Packages.pyinfra

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- pyinfra
- python313Packages.pyinfra
- python314Packages.pyinfra

  :white_check_mark: 3 packages built:

- python313Packages.pytest-testinfra
- python314Packages.pytest-testinfra
- salt
