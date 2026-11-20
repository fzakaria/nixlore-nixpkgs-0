From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groonga: 16.1.4 -> 16.1.5
Date: Fri, 20 Nov 2026 21:19:43 +0000
Message-ID: <590744.c7050886655@nixpkgs.nixlore.dev>
In-Reply-To: <590744@nixpkgs.nixlore.dev>
References: <590744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590744#issuecomment-7050886655
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590744`
Commit: [`b422888c6bfda9ec963612cd0629620c91dfb75a`](https://github.com/NixOS/nixpkgs/commit/b422888c6bfda9ec963612cd0629620c91dfb75a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b422888c6bfda9ec963612cd0629620c91dfb75a..pull/590744/head))
Merge: [`f81c75e8d219811c5e603e0674f013b82d8439ea`](https://github.com/NixOS/nixpkgs/commit/f81c75e8d219811c5e603e0674f013b82d8439ea)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44817639875/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ky05lw7s7ykv6lwkhmsibdha80iw4a2w-pgroonga-4.1.0 \
  /nix/store/819b722i7i2xzpyp0mmk96lr8qyl3q8l-pgroonga-4.1.0 \
  /nix/store/x26bmgb9nrjd52mn6fp5vl5m1f75xiif-pgroonga-4.1.0 \
  /nix/store/szmgiayxif88396pq86dy10v63m3c104-groonga-16.1.5 \
  /nix/store/i87ig0vj5lx85vyp4ny3qbaria895dv6-pgroonga-4.1.0 \
  /nix/store/kxj2qfc3nh46fv4fsbsk5yz0bgkag60w-pgroonga-4.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q17pa1bsxg7zbqmykrn8mp28wp92a3mw-pgroonga-4.1.0 \
  /nix/store/85m74kr025acn93q4sh92xlsyjybgdmp-groonga-16.1.5 \
  /nix/store/3ksjg52j9kf6mchv2jdqwc4h95rw087h-pgroonga-4.1.0 \
  /nix/store/ld8hc7fvsky9rbdsnkgidb5p56jq8lhf-pgroonga-4.1.0 \
  /nix/store/0sfpg24kn01dgwrijddd9dw2ll795ab8-pgroonga-4.1.0 \
  /nix/store/g9gakhharnqzi4bv2nwd68pci5xp03lc-pgroonga-4.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fgqmbygf5wsd002q5slg32lprvbjnvmy-pgroonga-4.1.0 \
  /nix/store/qwrc2m3ihyli8idz40k4813bvl2i0792-pgroonga-4.1.0 \
  /nix/store/zqgjk3kspq8c0q0frm431mb2dkk4pwx9-groonga-16.1.5 \
  /nix/store/canrq0wly4qq3ia8kqqxhfhcq1n6rj3y-pgroonga-4.1.0 \
  /nix/store/cx7g9h1ba3c066y0rizr5746pi3ma4cr-pgroonga-4.1.0 \
  /nix/store/l5yrgi5i6psc08hj2gw108d5pfskl4ql-pgroonga-4.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- groonga
- postgresql17Packages.pgroonga
- postgresqlPackages.pgroonga (postgresql18Packages.pgroonga)
- postgresql19Packages.pgroonga
- postgresql16Packages.pgroonga
- postgresql15Packages.pgroonga

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- groonga
- postgresql16Packages.pgroonga
- postgresqlPackages.pgroonga (postgresql18Packages.pgroonga)
- postgresql19Packages.pgroonga
- postgresql17Packages.pgroonga
- postgresql15Packages.pgroonga

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- groonga
- postgresql15Packages.pgroonga
- postgresql16Packages.pgroonga
- postgresql17Packages.pgroonga
- postgresqlPackages.pgroonga (postgresql18Packages.pgroonga)
- postgresql19Packages.pgroonga
