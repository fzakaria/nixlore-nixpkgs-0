From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bdffont: 0.0.39 -> 0.0.40
Date: Sun, 21 Jun 2026 06:35:40 +0000
Message-ID: <533809.c4761144829@nixpkgs.nixlore.dev>
In-Reply-To: <533809@nixpkgs.nixlore.dev>
References: <533809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533809#issuecomment-4761144829
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`39d7855`](https://github.com/Defelo/nixpkgs-review-gha/commit/39d78553f8397acb3ee69aafde3832a25a46edbc))

Command: `nixpkgs-review pr 533809`
Commit: [`cc9df252f06532dcb8ac696a64ce6d1544aa5123`](https://github.com/NixOS/nixpkgs/commit/cc9df252f06532dcb8ac696a64ce6d1544aa5123) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cc9df252f06532dcb8ac696a64ce6d1544aa5123..pull/533809/head))
Merge: [`7834754ae77f21ea7f980fd34b9052dd5dbd7f8b`](https://github.com/NixOS/nixpkgs/commit/7834754ae77f21ea7f980fd34b9052dd5dbd7f8b)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27894349074/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/w485mxkhhrhlzivdfnbm615k2fzcvv7k-python3.14-pixel-font-builder-0.0.47-dist \
  /nix/store/j3inqi80pxxs7a621wvbjaffd17lk68m-python3.13-pcffont-0.0.25-dist \
  /nix/store/rwrg2sdicz2hqkn709vqbkp5xqk2jvry-python3.12-ark-pixel-font-2025.08.24 \
  /nix/store/9ygwrz9absc9qb179qvrr29jif1xzn4g-python3.13-pixel-font-builder-0.0.47-dist \
  /nix/store/bysv3bi4y894x0k93f7yzswks2s11vc9-python3.14-bdffont-0.0.40 \
  /nix/store/lwv5hz7pl18zg43a0iqrg7rvi7r4iki6-python3.14-pcffont-0.0.25-dist \
  /nix/store/a8q5qjcpachx59d4adnssjycczhmnf2d-python3.13-bdffont-0.0.40 \
  /nix/store/z5scliybwyrxy5jvsnlllmbsljn3nbri-python3.13-bdffont-0.0.40-dist \
  /nix/store/rh6nnrlb6ix2pcngks7kslm0yrz4w93k-python3.14-pixel-font-builder-0.0.47 \
  /nix/store/jw086dnd6pf287qajh7j4fnxbz4g7k63-python3.14-pcffont-0.0.25 \
  /nix/store/vk0phsq53ah07wvyydj4fpmrlcj9hq3k-python3.14-bdffont-0.0.40-dist \
  /nix/store/5vawkdls6r538scw6l28zvqi0m8mx49q-python3.13-pcffont-0.0.25 \
  /nix/store/j1k6jjd71sd8j65skapc88gq7ywqf1g4-python3.13-pixel-font-builder-0.0.47
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/z0pqz3j6xd7w7j3dah2j2r7kg2a7zq16-python3.14-bdffont-0.0.40 \
  /nix/store/zz3iynm8zv2mmjgcvmq77v0m83y5kk9f-python3.13-bdffont-0.0.40 \
  /nix/store/38jqvw03g62ykjbmr97d5nsb9iwa8i7b-python3.13-bdffont-0.0.40-dist \
  /nix/store/gg3ip3aghjygx772aqb5ccg4gy49yjfy-python3.13-pcffont-0.0.25 \
  /nix/store/0szzyfxpndgw3vxki3gr9bik4ibzj67x-python3.14-pixel-font-builder-0.0.47 \
  /nix/store/awff0vwf07br6dzp78hszx88vssfwifq-python3.14-bdffont-0.0.40-dist \
  /nix/store/scvkqphbgcq6n19r6d7jzlr1gqxh4066-python3.14-pixel-font-builder-0.0.47-dist \
  /nix/store/iq8200pqzdrdbmvsnzc4p35j47wqfja4-python3.13-pixel-font-builder-0.0.47 \
  /nix/store/bz9dgvf0qvhsljwpjw3lsy9hhknd6f9w-python3.13-pixel-font-builder-0.0.47-dist \
  /nix/store/kj1d2hvi90ianz2i24qb31215c3iazds-python3.12-ark-pixel-font-2025.08.24 \
  /nix/store/w7xm21lbhmd37dy9597sha0clb9x34fd-python3.14-pcffont-0.0.25-dist \
  /nix/store/skz63r9q21i9i1hk9q1gyciniyrba86b-python3.13-pcffont-0.0.25-dist \
  /nix/store/5ibvg403l9jhg5bqa0348c800dznyc2v-python3.14-pcffont-0.0.25
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/myx8zpcqgy340j99aacv8bvw3541416h-python3.12-ark-pixel-font-2025.08.24 \
  /nix/store/h19k0gjg66bjrf8vhgvn5pknws1qwkqy-python3.13-pcffont-0.0.25 \
  /nix/store/ln6qhhjx4i8ccbvgik21dlivxfw9ic9w-python3.13-pixel-font-builder-0.0.47 \
  /nix/store/wk7rlk2m6q4fkr6g869gw9v696nm92ha-python3.13-pixel-font-builder-0.0.47-dist \
  /nix/store/anhzpjq4pvp02za44zx4qb0n0074gqsb-python3.14-pcffont-0.0.25 \
  /nix/store/s8m5ylixb3hkrgf2wasijzf6z8c32jsz-python3.14-pcffont-0.0.25-dist \
  /nix/store/xzgpj2fv0j9xvs1bvjrz2dqmba9kgl1f-python3.13-pcffont-0.0.25-dist \
  /nix/store/3xckmb3vwb9irx63zccjpfkl67cyifmz-python3.14-pixel-font-builder-0.0.47 \
  /nix/store/anx4v252sjgna5g4niwkdjch5ay23ivp-python3.13-bdffont-0.0.40 \
  /nix/store/da9v7bb5gq1bscp2zfmdjxnfq0xy6xw5-python3.14-bdffont-0.0.40-dist \
  /nix/store/c4rmgllbjz7d2bh79r4d0aq8m5rv2yj2-python3.14-bdffont-0.0.40 \
  /nix/store/jgcks1xd961a542qixsdblgq6aq74rab-python3.14-pixel-font-builder-0.0.47-dist \
  /nix/store/vxkwzk8x116yz662x0y1yf9my5nlxfcr-python3.13-bdffont-0.0.40-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/yxhd4q4734gh5xgs1saijxpr67p201qy-python3.13-pixel-font-builder-0.0.47-dist \
  /nix/store/683rkpzy33kmg3fvihn05j2dw3sg7psi-python3.14-pcffont-0.0.25 \
  /nix/store/z79flg58ng82n1zag7dn67wflbwyxcxp-python3.14-pcffont-0.0.25-dist \
  /nix/store/bn84nhf52yn120f36cv0d06vbvhszakg-python3.14-pixel-font-builder-0.0.47-dist \
  /nix/store/q96r5nb5zing9px1za31w4j6lk5zd0c4-python3.14-pixel-font-builder-0.0.47 \
  /nix/store/iysdwsz51g6n1qxrjz8f65f6idnaz4wc-python3.12-ark-pixel-font-2025.08.24 \
  /nix/store/v5awn6kkszsq4x4gkfy447f0q350kapv-python3.13-pcffont-0.0.25 \
  /nix/store/5q6vfp9yqf3nqdw5i2qlkwnisj6kxvsh-python3.13-pixel-font-builder-0.0.47 \
  /nix/store/nhk8fnsqf3668iqd2ypq3zzjs1p4ksfd-python3.14-bdffont-0.0.40-dist \
  /nix/store/rlw5gh81qx36g2bvc4w29v1w3biwclqg-python3.13-bdffont-0.0.40-dist \
  /nix/store/k78avmdccdjv0ngyhvlis59xsmy8b669-python3.13-bdffont-0.0.40 \
  /nix/store/l95iwm5387rxf816ywddkz9awaz8mnnm-python3.13-pcffont-0.0.25-dist \
  /nix/store/h3f9lpw39ajdfq4ybzbgs9v7m8y0gwsb-python3.14-bdffont-0.0.40
```
---
### `x86_64-linux`
:white_check_mark: 7 packages built:

- ark-pixel-font
- python313Packages.bdffont
- python313Packages.pcffont
- python313Packages.pixel-font-builder
- python314Packages.bdffont
- python314Packages.pcffont
- python314Packages.pixel-font-builder

---
### `aarch64-linux`
:white_check_mark: 7 packages built:

- ark-pixel-font
- python313Packages.bdffont
- python313Packages.pcffont
- python313Packages.pixel-font-builder
- python314Packages.bdffont
- python314Packages.pcffont
- python314Packages.pixel-font-builder

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 7 packages built:

- ark-pixel-font
- python313Packages.bdffont
- python313Packages.pcffont
- python313Packages.pixel-font-builder
- python314Packages.bdffont
- python314Packages.pcffont
- python314Packages.pixel-font-builder

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 7 packages built:

- ark-pixel-font
- python313Packages.bdffont
- python313Packages.pcffont
- python313Packages.pixel-font-builder
- python314Packages.bdffont
- python314Packages.pcffont
- python314Packages.pixel-font-builder
