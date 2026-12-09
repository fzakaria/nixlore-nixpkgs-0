From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.proton-vpn-api-core: 6.2.0 -> 6.3.0
Date: Wed, 09 Dec 2026 10:00:08 +0000
Message-ID: <599699.c7547310257@nixpkgs.nixlore.dev>
In-Reply-To: <599699@nixpkgs.nixlore.dev>
References: <599699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599699#issuecomment-7547310257
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 599699`
Commit: [`1a67d37e5f260fd7fe91fc358dfadbfd78ec6d92`](https://github.com/NixOS/nixpkgs/commit/1a67d37e5f260fd7fe91fc358dfadbfd78ec6d92) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1a67d37e5f260fd7fe91fc358dfadbfd78ec6d92..pull/599699/head))
Merge: [`c3d0e6254b8b96a4841120c03207f124bae89d99`](https://github.com/NixOS/nixpkgs/commit/c3d0e6254b8b96a4841120c03207f124bae89d99)

Triggered by @schembriaiden (81376423)
Logs: https://github.com/schembriaiden/nixpkgs-review-gha/actions/runs/48274258030/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/707c5c6vgzq1kcccq30gkgvjkfrayi2b-python3.13-proton-vpn-api-core-6.3.0 \
  /nix/store/na9kq11lr9pdhd5gv9zd4vdyh71hm4wm-proton-vpn-cli-1.1.2-dist \
  /nix/store/v7rn00ci22zxcx501amhhi8lwhlza1c2-python3.13-proton-vpn-api-core-6.3.0-dist \
  /nix/store/9sp6c9zmfic1p5rinr89vhlmcf9nkmjb-python3.14-proton-vpn-daemon-0.14.1-dist \
  /nix/store/m747bss59g4wzznj27hbgaln8d3pxslb-proton-vpn-cli-1.1.2 \
  /nix/store/sq8wm7pnfg1ccgg8fzlzxxl0jgpv8h91-proton-vpn-4.20.0 \
  /nix/store/gc50jh2pli5c5h0z70gxqs69c58zlr7p-python3.14-proton-vpn-daemon-0.14.1 \
  /nix/store/8y6lk32scwz5nn9qs243xs266012my2z-python3.13-proton-vpn-daemon-0.14.1-dist \
  /nix/store/x0ss6wyf5ypfzpiwrf9x11bx5wj7bn7x-python3.14-proton-vpn-api-core-6.3.0-dist \
  /nix/store/y1l3fkxss4sfqgv2i0z35d21wrzrsja0-python3.14-proton-vpn-api-core-6.3.0 \
  /nix/store/r2swjpl19sx9wgvinx4q33rgw1hfz1za-proton-vpn-4.20.0-dist \
  /nix/store/kcw2widhv9j8yjdil25nky4v6v9zjhnb-python3.13-proton-vpn-daemon-0.14.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://schembriaiden.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    schembriaiden.cachix.org-1:RZFUtz2M+lZMB92WeB1Sr7HuwEmE5AIKgswai7oG8is=
  ' \
  /nix/store/nny5y9dc79idq0n0pb4h1kcr1rmhk96z-python3.14-proton-vpn-daemon-0.14.1 \
  /nix/store/l0hfy97hv6z3ya1s8hbqcjlrqjprd1j4-python3.13-proton-vpn-api-core-6.3.0 \
  /nix/store/jbg4g72dfp98c8xkvzw8icwzmimxsahs-proton-vpn-cli-1.1.2 \
  /nix/store/x1r8szlszvnd0cwp0gn6bxzq26a4r02d-python3.14-proton-vpn-api-core-6.3.0-dist \
  /nix/store/zw791v40qfsxdqi2vl8hz6a0mwm3x8i5-python3.13-proton-vpn-api-core-6.3.0-dist \
  /nix/store/n2hgb39jmy86pp77jhi49as919x9x0zs-python3.13-proton-vpn-daemon-0.14.1 \
  /nix/store/2vhbw1y6gf032mhfaf3lqm0m9ry4wygf-proton-vpn-4.20.0-dist \
  /nix/store/ny9krmmqsyp20j3v34kpqp36z5yhik2x-python3.14-proton-vpn-api-core-6.3.0 \
  /nix/store/wn7qv744pvcz2ffq1hh342iaayx2bi60-proton-vpn-4.20.0 \
  /nix/store/ggga56hhnlc7f039nax568ap46nqi8dh-proton-vpn-cli-1.1.2-dist \
  /nix/store/cgcbqcs11xp72l2k5526i770lyh5rdb9-python3.13-proton-vpn-daemon-0.14.1-dist \
  /nix/store/028nmd3rrdcjlnhaxs1nbz41hsiz058b-python3.14-proton-vpn-daemon-0.14.1-dist
```
---
### `x86_64-linux`
:white_check_mark: 6 packages built:

- python313Packages.proton-vpn-api-core
- proton-vpn-cli
- python314Packages.proton-vpn-api-core
- python314Packages.proton-vpn-daemon
- python313Packages.proton-vpn-daemon
- proton-vpn

---
### `aarch64-linux`
:white_check_mark: 6 packages built:

- python313Packages.proton-vpn-api-core
- proton-vpn-cli
- python314Packages.proton-vpn-api-core
- python314Packages.proton-vpn-daemon
- python313Packages.proton-vpn-daemon
- proton-vpn
