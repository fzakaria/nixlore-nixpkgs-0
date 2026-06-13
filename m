From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.low-index: 1.2.1 -> 1.3
Date: Sat, 13 Jun 2026 14:36:52 +0000
Message-ID: <531372.c4698820674@nixpkgs.nixlore.dev>
In-Reply-To: <531372@nixpkgs.nixlore.dev>
References: <531372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531372#issuecomment-4698820674
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531372`
Commit: [`5d6d986a6466f2f0485de3ca04da3d0c8c945ee6`](https://github.com/NixOS/nixpkgs/commit/5d6d986a6466f2f0485de3ca04da3d0c8c945ee6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5d6d986a6466f2f0485de3ca04da3d0c8c945ee6..pull/531372/head))
Merge: [`22b4b8677aeb9c0a9ffdafaf897dea5cf853f20b`](https://github.com/NixOS/nixpkgs/commit/22b4b8677aeb9c0a9ffdafaf897dea5cf853f20b)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27469242375/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/0py13ziwc3870969gjmjkg2syk66qdqp-python3.13-low-index-1.3-dist \
  /nix/store/09d5nsf7k1nsan9bda4yisaiw7hym3c2-python3.13-snappy-3.3.2-dist \
  /nix/store/vshpkc6c3y10zpl6pq321nx18plp34c1-python3.14-low-index-1.3 \
  /nix/store/irmbnfhy00la8fjbxmc6jz6r9vwyn9xl-python3.13-snappy-3.3.2 \
  /nix/store/s8ddngrqbiii3i6s4injqpgdsrr4zm36-python3.14-snappy-3.3.2-dist \
  /nix/store/ngmbm0lp766jfsk5dsrj2g0mygzi9jmz-python3.14-low-index-1.3-dist \
  /nix/store/mbvd91bjsgkqyn7qys5dm2ijz8d2nv1r-python3.14-snappy-3.3.2 \
  /nix/store/d9bwyppa353yqg9b1k3agyxhvcn0iarc-python3.13-snappy-3.3.2-doc \
  /nix/store/pxd65sxbmn5sc32h3y8ic9fjr2mwapk0-python3.14-snappy-3.3.2-doc \
  /nix/store/03bbyx2jck677lfw5f6z2x0n6hprf6vn-python3.13-low-index-1.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/wk77c5h46n9fcbdzyvzr2zqm9cn2w4h3-python3.14-snappy-3.3.2 \
  /nix/store/gh8syl79dn6piwm9mk1ymsy3hljypkka-python3.13-snappy-3.3.2 \
  /nix/store/dchs2rzj3p1cf3l2r1aas8ad592bnqzl-python3.14-snappy-3.3.2-doc \
  /nix/store/c1zb52l7fvr82pc0rb9x8v5yr7qzdvq0-python3.13-snappy-3.3.2-doc \
  /nix/store/fk176h3v2lrrbdpixds7nfq3s8jnn0kr-python3.13-low-index-1.3-dist \
  /nix/store/zd7nm5ywn9vls4nss7hv8rl4yhnx9wvz-python3.13-low-index-1.3 \
  /nix/store/bmj4nyamzlqllz4c0viaczg3wddki612-python3.13-snappy-3.3.2-dist \
  /nix/store/bf07ip14ljzs36mpn05fy3q7g5q1a062-python3.14-snappy-3.3.2-dist \
  /nix/store/z8wz2vc8a3h20lnylqgvswzcnmxm50ck-python3.14-low-index-1.3 \
  /nix/store/h926xyfk29camm5nmjks6gjdx91nrqhg-python3.14-low-index-1.3-dist
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/1x8b9rh8k8yp6zjg6svizcr4gi8r4jln-python3.13-low-index-1.3 \
  /nix/store/fccp8d1mkhbkdh4r98nymyiz1pybsxhy-python3.14-low-index-1.3-dist \
  /nix/store/8s0mp5s3ga2vmpnbhbrb7z60pr3amn1l-python3.14-snappy-3.3.2 \
  /nix/store/bcyp9bqc25pqg2knq3qwrslcbz8q5dis-python3.13-low-index-1.3-dist \
  /nix/store/fbdzn1nk7hfqjslmwv937ylq8rh7sd7s-python3.13-snappy-3.3.2-dist \
  /nix/store/jv44y1nl1l2cgk00cavpci39b56m4c0l-python3.13-snappy-3.3.2 \
  /nix/store/sgfmaa7h09z3qmghpwh45j3dc7mzrqfq-python3.14-snappy-3.3.2-doc \
  /nix/store/809wkmmsaf8aswni2wz34587w1ajk6m8-python3.14-low-index-1.3 \
  /nix/store/mz2rxj6g2nab6zsadl53apzwcyz459w0-python3.13-snappy-3.3.2-doc \
  /nix/store/v11ddv43ahc35ha9ls6lp2qwvv2wiqv2-python3.14-snappy-3.3.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/f4wjlqf4x0gahlk1jfzw3b6miii6hypa-python3.14-snappy-3.3.2-doc \
  /nix/store/dzv4fghhnwz53mvzpjgy6b6anylbhwc5-python3.13-snappy-3.3.2-dist \
  /nix/store/8j5f26730f586qhljn3kscgz865z58h8-python3.14-low-index-1.3-dist \
  /nix/store/zyjq12kdj9sda6aq2g8b6c8ij2a3r6s2-python3.13-low-index-1.3-dist \
  /nix/store/873z580bm7ys4ksnfrdpax4m8xcbi612-python3.13-low-index-1.3 \
  /nix/store/s3db490sl6m4yy4jlf962h5fw59d0894-python3.13-snappy-3.3.2-doc \
  /nix/store/ciql80jrx5b2z2i5kgqlflnanja69vh4-python3.14-snappy-3.3.2-dist \
  /nix/store/d9p6blyjbb1g4g708dmvnz2vn78iwlf1-python3.14-snappy-3.3.2 \
  /nix/store/zp1iw1xl45r360iy8sc2mb2b0l2cz7mb-python3.14-low-index-1.3 \
  /nix/store/mmkp35s4y99hk51zfc4g77x46yxb818h-python3.13-snappy-3.3.2
```
---
### `x86_64-linux`
:white_check_mark: 4 packages built:

- python313Packages.low-index
- snappy-topology (python313Packages.snappy)
- python314Packages.low-index
- python314Packages.snappy

---
### `aarch64-linux`
:white_check_mark: 4 packages built:

- python313Packages.low-index
- snappy-topology (python313Packages.snappy)
- python314Packages.low-index
- python314Packages.snappy

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 4 packages built:

- python313Packages.low-index
- snappy-topology (python313Packages.snappy)
- python314Packages.low-index
- python314Packages.snappy

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 4 packages built:

- python313Packages.low-index
- snappy-topology (python313Packages.snappy)
- python314Packages.low-index
- python314Packages.snappy
