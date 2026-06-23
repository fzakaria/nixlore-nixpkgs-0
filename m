From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.blasthttp: init at 0.9.0, python3Packages.badsecrets: 0.13.47 -> 1.2.0
Date: Tue, 23 Jun 2026 10:53:01 +0000
Message-ID: <534422.c4778418204@nixpkgs.nixlore.dev>
In-Reply-To: <534422@nixpkgs.nixlore.dev>
References: <534422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534422#issuecomment-4778418204
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 534422`
Commit: [`6400c97afd0e6613c4fb0fbddf548cdc60790ad5`](https://github.com/NixOS/nixpkgs/commit/6400c97afd0e6613c4fb0fbddf548cdc60790ad5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6400c97afd0e6613c4fb0fbddf548cdc60790ad5..pull/534422/head))
Merge: [`0ff991229ffb11f31087b5d60d005fec22d71f14`](https://github.com/NixOS/nixpkgs/commit/0ff991229ffb11f31087b5d60d005fec22d71f14)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28020208309/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/k6iq2qafl6skhw7k8lkqz2y4x7vsr2qy-python3.14-badsecrets-1.2.0-dist \
  /nix/store/yvy55z06d1qszm1y2yvv2hazhyvh5za8-python3.13-badsecrets-1.2.0-dist \
  /nix/store/bdb2cbjx06wkjdrj4j2in03w8rq5fzja-python3.13-badsecrets-1.2.0 \
  /nix/store/n4wgrgmpdycyyn1klvlyn7gv19j3ryii-python3.14-badsecrets-1.2.0 \
  /nix/store/0i019368yp0074c57lfjmlrivnglra37-python3.13-blasthttp-0.9.0 \
  /nix/store/nzv03pg4dxyk22xp5f53mkbgg1cr1qff-python3.13-blasthttp-0.9.0-dist \
  /nix/store/wslwrg0yp4rrm0mcfn38lrrfa8cyzzav-python3.14-blasthttp-0.9.0-dist \
  /nix/store/75rby9nizgqkw7vixrilmrf42q4qmccd-python3.14-blasthttp-0.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/pfiyzi792r7hvbgcc8bz6a5acyvd2r0x-python3.14-badsecrets-1.2.0 \
  /nix/store/bj35pkwmhsjhqcvsnjcyxrzspa7a053d-python3.13-badsecrets-1.2.0 \
  /nix/store/z60lhcwas5bgjhpq4vd74iqgbwalllgn-python3.13-blasthttp-0.9.0-dist \
  /nix/store/8gsb1xl4x2gdcwhicndihvv2qrq7ypi4-python3.14-blasthttp-0.9.0 \
  /nix/store/pyzknmhpdpbd6ib8avanqncxb7yaqn5m-python3.14-badsecrets-1.2.0-dist \
  /nix/store/x98zwhl0xvvs9xac4mbh9l429xcf0h2h-python3.13-blasthttp-0.9.0 \
  /nix/store/qljx8skyjys0m7cyrpqlirg6236w30al-python3.13-badsecrets-1.2.0-dist \
  /nix/store/jxx8qc97nwym58laciqlqd26s31dhbk0-python3.14-blasthttp-0.9.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/l2a21zi1fvxf4avw0mx3g7z8fkr2z0wy-python3.13-blasthttp-0.9.0 \
  /nix/store/bsmp6fn4vwjir63256wpllqr7y3w0y3y-python3.13-badsecrets-1.2.0 \
  /nix/store/kq7aa6ifnk8fbp1mxy2parw8rcmvm18d-python3.14-badsecrets-1.2.0-dist \
  /nix/store/8r02jkm067y5q2jz2c7bxnnaid0f7rpy-python3.14-badsecrets-1.2.0 \
  /nix/store/bqrkhp3ps9i68112zzj70jn308zv785p-python3.13-blasthttp-0.9.0-dist \
  /nix/store/c73jf6bh5lffgn3yl6ldczwgnj6jfwcf-python3.14-blasthttp-0.9.0-dist \
  /nix/store/pbiac6ha0i8iwx2bvh6iaqknbm0a2i79-python3.13-badsecrets-1.2.0-dist \
  /nix/store/vn2ns6jrpqyhxjy893wzd3d7ldwyw36k-python3.14-blasthttp-0.9.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/jmj158j6m3z316dl756kb4jiaaavznqf-python3.14-blasthttp-0.9.0 \
  /nix/store/m8bdz1z10zm0h4iy6fbcx4a76rqqwnk7-python3.13-blasthttp-0.9.0 \
  /nix/store/25dfmjl4ji6mmnrqgk0xg6xpncy91l38-python3.13-badsecrets-1.2.0-dist \
  /nix/store/p2l56b2q93d2g57542kbday32g3a6sv1-python3.13-badsecrets-1.2.0 \
  /nix/store/hp7sfpgqd2k41s47sm8gv3l7kmyv21l1-python3.14-blasthttp-0.9.0-dist \
  /nix/store/pgy1wy30crs7n5q9digzqpkbcx71m2w3-python3.14-badsecrets-1.2.0-dist \
  /nix/store/djl6i4g8vf88z8y62xkdk6k1gvfjsp2p-python3.14-badsecrets-1.2.0 \
  /nix/store/00x8k52b67m6pryfliw1pwqn37v8p13k-python3.13-blasthttp-0.9.0-dist
```
---
### `x86_64-linux`
:white_check_mark: 4 packages built:

- badsecrets (python313Packages.badsecrets)
- python313Packages.blasthttp
- python314Packages.badsecrets
- python314Packages.blasthttp

---
### `aarch64-linux`
:white_check_mark: 4 packages built:

- badsecrets (python313Packages.badsecrets)
- python313Packages.blasthttp
- python314Packages.badsecrets
- python314Packages.blasthttp

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 4 packages built:

- badsecrets (python313Packages.badsecrets)
- python313Packages.blasthttp
- python314Packages.badsecrets
- python314Packages.blasthttp

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 4 packages built:

- badsecrets (python313Packages.badsecrets)
- python313Packages.blasthttp
- python314Packages.badsecrets
- python314Packages.blasthttp
