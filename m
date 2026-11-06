From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.devpi-common: 4.1.1 -> 4.1.2
Date: Fri, 06 Nov 2026 03:26:15 +0000
Message-ID: <582981.c6676036653@nixpkgs.nixlore.dev>
In-Reply-To: <582981@nixpkgs.nixlore.dev>
References: <582981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582981#issuecomment-6676036653
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 582981`
Commit: [`7152c961059347818e542bb245bd36ca0df6948e`](https://github.com/NixOS/nixpkgs/commit/7152c961059347818e542bb245bd36ca0df6948e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7152c961059347818e542bb245bd36ca0df6948e..pull/582981/head))
Merge: [`8612aa81d8a5db82cbf3af4be17978e252edd424`](https://github.com/NixOS/nixpkgs/commit/8612aa81d8a5db82cbf3af4be17978e252edd424)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42155187168/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a2jyc9cilkvv58iwmhnrkqdap61kx177-python3.13-devpi-server-6.20.3 \
  /nix/store/ii33hwwh1wfbyrq6mxj0q393rg31w4g5-python3.14-devpi-common-4.1.2 \
  /nix/store/9yqjmq7slqarfmr12d5r8nljl03w55gj-python3.13-devpi-common-4.1.2-dist \
  /nix/store/vhyb2hy3s6bxwg8ii5g4gqbclpynq43c-python3.13-devpi-ldap-2.1.1-unstable-2026-01-22-dist \
  /nix/store/nf9vh1v5v577vg7rw0c8nglrrk7nrxa4-python3.13-devpi-server-6.20.3-dist \
  /nix/store/hmiagqxjj705jifcw7dwh7bj2c6f0i16-python3.13-devpi-common-4.1.2 \
  /nix/store/168xyyq1ipwvzvcdz7qy7j20j10zv32b-python3.13-devpi-ldap-2.1.1-unstable-2026-01-22 \
  /nix/store/h9ni3x513rfcwjpkbnww5arp3040m2bl-python3.14-devpi-common-4.1.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ddfkz8iwzcnnx80r2w3q81jxd58yr3c2-python3.14-devpi-ldap-2.1.1-unstable-2026-01-22-dist \
  /nix/store/mqmqrds12qw11fpp9kd3sfhxh8kjh3pc-python3.13-devpi-server-6.20.3-dist \
  /nix/store/fpx33l41biq1h2gna7lsfbgb5i7r0dg3-devpi-client-7.2.1 \
  /nix/store/kpnpv1x9d6lsd27ipvzlxcd2q77jzcqv-python3.14-devpi-common-4.1.2-dist \
  /nix/store/byixg7bmj41l50b3cp9pa3fsb0kbac84-python3.13-devpi-common-4.1.2 \
  /nix/store/m1z84264g4farc87c1s4771jwfjmfncj-python3.14-devpi-server-6.20.3 \
  /nix/store/6gknhhl2q523zwlnp99f6gkq312r1lx6-python3.13-devpi-common-4.1.2-dist \
  /nix/store/ydrg8sb776i5z7j9izycpj0giicf10mg-python3.13-devpi-ldap-2.1.1-unstable-2026-01-22 \
  /nix/store/cjkmnmfx8sq40jn9j90n7jhwqhm6kgg1-python3.14-devpi-common-4.1.2 \
  /nix/store/nx54mcf0251p15f39lg7cs92w3jqq0q1-python3.13-devpi-ldap-2.1.1-unstable-2026-01-22-dist \
  /nix/store/5qhgg3yi1aa3dhlql53jd9y7qvzadvdx-devpi-6.20.3 \
  /nix/store/j4h2kifym7rjsxq6s5vwdn4fxdr329iv-devpi-client-7.2.1-dist \
  /nix/store/jrnjy766sq5xk4jd7pqrz8zy239qpmrk-python3.14-devpi-ldap-2.1.1-unstable-2026-01-22 \
  /nix/store/0a8c0zas80312gx1pjy10vsp4qmh4bch-python3.13-devpi-server-6.20.3 \
  /nix/store/460a4f7spp6pq8hd55ri0ynqz4sdr5yj-python3.14-devpi-server-6.20.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0clfnv6gzi56plx6jz9m6ic10m9zns9l-python3.13-devpi-common-4.1.2-dist \
  /nix/store/bg12dmrclcqih3ip9dxk1sq2mqpxm83l-python3.13-devpi-server-6.20.3-dist \
  /nix/store/nzk0c3x9q0rk0gfiv4bnvi76gqxs43vk-python3.14-devpi-ldap-2.1.1-unstable-2026-01-22 \
  /nix/store/klylc2fzz7pvqnqjlf94v1336f4w9afp-python3.13-devpi-common-4.1.2 \
  /nix/store/1nrach475hrkdwq5i0bdqjcjkdivwf27-python3.14-devpi-server-6.20.3-dist \
  /nix/store/zqd24id21zlpqnrzl83l9m6j4qgfn0id-devpi-client-7.2.1 \
  /nix/store/cwjv5s1sgmya0zqbhgyjxdzfkqkv779g-python3.13-devpi-ldap-2.1.1-unstable-2026-01-22-dist \
  /nix/store/3qj0nydp03vhmyc6vx5yc3p2v32rswvc-python3.14-devpi-common-4.1.2-dist \
  /nix/store/91b0gd4ls2xcdk4r4wpf8mb6a2vn9s8w-python3.14-devpi-server-6.20.3 \
  /nix/store/5p1yrn6flmi4wr56k4xzslx17vqn08qs-python3.13-devpi-ldap-2.1.1-unstable-2026-01-22 \
  /nix/store/cx068n13ifcpp3wsic8dfa36gs62v0ck-devpi-6.20.3 \
  /nix/store/bs7fsi48q1gnaw8l5f4avjf400lwdpci-python3.14-devpi-ldap-2.1.1-unstable-2026-01-22-dist \
  /nix/store/l2i6pmhy5p6jmfw2s3l6q68qbsrhq6wx-devpi-client-7.2.1-dist \
  /nix/store/wlzn68hqqa07n33q1h6p1sfbfgsir3zz-python3.13-devpi-server-6.20.3 \
  /nix/store/rixzk30lqk6zfi630wzdbahmkrx4idng-python3.14-devpi-common-4.1.2
```
---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.devpi-web
- devpi-server
- python314Packages.devpi-server
- python314Packages.devpi-web
- python314Packages.devpi-ldap
- devpi-client

  :white_check_mark: 4 packages built:

- python313Packages.devpi-common
- python313Packages.devpi-ldap
- python313Packages.devpi-server
- python314Packages.devpi-common

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.devpi-web
- python314Packages.devpi-web

  :white_check_mark: 8 packages built:

- python313Packages.devpi-common
- python313Packages.devpi-ldap
- python313Packages.devpi-server
- python314Packages.devpi-common
- devpi-server
- python314Packages.devpi-server
- python314Packages.devpi-ldap
- devpi-client

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.devpi-web
- python314Packages.devpi-web

  :white_check_mark: 8 packages built:

- devpi-client
- devpi-server
- python313Packages.devpi-common
- python313Packages.devpi-ldap
- python313Packages.devpi-server
- python314Packages.devpi-common
- python314Packages.devpi-ldap
- python314Packages.devpi-server
