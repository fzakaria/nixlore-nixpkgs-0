From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.asyncprawcore: 3.0.2 -> 4.0.0; python3Packages.asyncpraw: 7.8.1-unstable-2025-10-08 -> 8.0.1
Date: Sun, 14 Jun 2026 11:14:52 +0000
Message-ID: <531613.c4701570331@nixpkgs.nixlore.dev>
In-Reply-To: <531613@nixpkgs.nixlore.dev>
References: <531613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531613#issuecomment-4701570331
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531613`
Commit: [`8cecd2e8285a86b3a28560657283009d28588e95`](https://github.com/NixOS/nixpkgs/commit/8cecd2e8285a86b3a28560657283009d28588e95) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8cecd2e8285a86b3a28560657283009d28588e95..pull/531613/head))
Merge: [`3b5f2a8e3394d16653706cee38a96469c3eef426`](https://github.com/NixOS/nixpkgs/commit/3b5f2a8e3394d16653706cee38a96469c3eef426)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27496880683/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/4s1i5y31bpgs2vrx9pz4zd5446lxs9j1-python3.14-asyncpraw-8.0.0-dist \
  /nix/store/k2iw4vsdv5frmqhgx4mkrg7if00lchx4-python3.13-asyncpraw-8.0.0 \
  /nix/store/9rpw8d9ng4hssqwd47gwx1d85i6z4iya-python3.14-asyncprawcore-4.0.0 \
  /nix/store/cwq9940brrqbpp9fl6y36myw6wza8p6i-python3.14-asyncpraw-8.0.0 \
  /nix/store/xqvnr29wwbyn7k2mkbazh8kdh62zxba6-python3.14-asyncprawcore-4.0.0-dist \
  /nix/store/dm5fwdn8gg4jzyj8scx34kl95741krdv-python3.13-asyncprawcore-4.0.0-dist \
  /nix/store/3fb0fa9kp0d22yr9rwy4c7vaxgglrqln-python3.13-asyncprawcore-4.0.0 \
  /nix/store/gbyz2nbspsy4lsv8czh4n71lfjld7f0k-python3.13-asyncpraw-8.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/cv8a083wrwcyifbk0m45gxw348lk4ijm-python3.13-asyncpraw-8.0.0 \
  /nix/store/rwqjkvi85azlbar8qp91z97gxl1rqq12-python3.13-asyncprawcore-4.0.0 \
  /nix/store/c2vb117g3v5qslplaasyrjkbrvjks89p-python3.14-asyncpraw-8.0.0-dist \
  /nix/store/ch4jc52ab4wikmkimpilzqlqngwnypki-python3.14-asyncpraw-8.0.0 \
  /nix/store/xb19zvjajw0ckngdiv4dvibxdb9fmngf-python3.14-asyncprawcore-4.0.0 \
  /nix/store/fy9wdmwqrnnx5ik93jqlyi7izy72sbld-python3.13-asyncpraw-8.0.0-dist \
  /nix/store/fgd138kqydgbd631g5vjvbszahnch9hf-python3.14-asyncprawcore-4.0.0-dist \
  /nix/store/28v254b3rh0drf55hgbygnaal1vwkv00-python3.13-asyncprawcore-4.0.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/b1c6prh3xkknnnddci45byysg7705wdf-python3.14-asyncpraw-8.0.0 \
  /nix/store/iambq75bd11w0gda8hl5c8am9ipv6wfm-python3.13-asyncprawcore-4.0.0 \
  /nix/store/n98brm8rf3wn1dyw9x5brdf5xsmzchdd-python3.13-asyncpraw-8.0.0 \
  /nix/store/wdw5s4gn2kbgzvjrknzmjfbq98cxwfc5-python3.13-asyncpraw-8.0.0-dist \
  /nix/store/idadwv2jxdh02py8f2g1jbyq44blvwsk-python3.14-asyncpraw-8.0.0-dist \
  /nix/store/qzd4jvg56b8wn0f5lji01s2k7x46x1wk-python3.13-asyncprawcore-4.0.0-dist \
  /nix/store/fadvf1x0drrfwyinhq7mxdqcsw1qrwb4-python3.14-asyncprawcore-4.0.0-dist \
  /nix/store/hcd84dkycwhz1dlflv20fjpny6linxl1-python3.14-asyncprawcore-4.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/kg82825acbpm3ga3grwbmfcqkxkmybrd-python3.14-asyncpraw-8.0.0 \
  /nix/store/8b6zsd5yi0lmahgc75ay1b7pn1xl1s7y-python3.13-asyncprawcore-4.0.0-dist \
  /nix/store/fkc19l8wr8pi5a0gaxbi9smw31chgh09-python3.14-asyncprawcore-4.0.0-dist \
  /nix/store/al6r8adb2fh1dx1qjvja214c2np5cisc-python3.13-asyncpraw-8.0.0-dist \
  /nix/store/as6z8hw2w4pca3bc1kks5ivi8z9p1dll-python3.13-asyncpraw-8.0.0 \
  /nix/store/c4ywxsrl7nwdv4m7zdypg9w4nxcnzx0w-python3.14-asyncpraw-8.0.0-dist \
  /nix/store/j88s43l9l813n11y4v1z6h16jdn2a75c-python3.14-asyncprawcore-4.0.0 \
  /nix/store/aahjgjf9k8lqw10ss81cys5180i29i1w-python3.13-asyncprawcore-4.0.0
```
---
### `x86_64-linux`
:white_check_mark: 4 packages built:

- python313Packages.asyncpraw
- python313Packages.asyncprawcore
- python314Packages.asyncpraw
- python314Packages.asyncprawcore

---
### `aarch64-linux`
:white_check_mark: 4 packages built:

- python313Packages.asyncpraw
- python313Packages.asyncprawcore
- python314Packages.asyncpraw
- python314Packages.asyncprawcore

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 4 packages built:

- python313Packages.asyncpraw
- python313Packages.asyncprawcore
- python314Packages.asyncpraw
- python314Packages.asyncprawcore

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 4 packages built:

- python313Packages.asyncpraw
- python313Packages.asyncprawcore
- python314Packages.asyncpraw
- python314Packages.asyncprawcore
