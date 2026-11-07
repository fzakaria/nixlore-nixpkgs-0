From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.robotframework-assertion-engine: 3.5.0 -> 5.0.1
Date: Sat, 07 Nov 2026 06:53:16 +0000
Message-ID: <584279.c6703595976@nixpkgs.nixlore.dev>
In-Reply-To: <584279@nixpkgs.nixlore.dev>
References: <584279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584279#issuecomment-6703595976
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584279`
Commit: [`771b8170f42ec93e29f52427bbd4c7a2b9e1a355`](https://github.com/NixOS/nixpkgs/commit/771b8170f42ec93e29f52427bbd4c7a2b9e1a355) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/771b8170f42ec93e29f52427bbd4c7a2b9e1a355..pull/584279/head))
Merge: [`f08c97f724eaa5611a8afd6d10679d4db0017a3f`](https://github.com/NixOS/nixpkgs/commit/f08c97f724eaa5611a8afd6d10679d4db0017a3f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42348499172/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3nzwyrhp3l5x2jjn3c8n964700d7c4h5-python3.14-robotframework-assertion-engine-5.0.1-dist \
  /nix/store/0l1d312dw6bakf1hcrah5wyprqc7ivph-python3.14-robotframework-assertion-engine-5.0.1 \
  /nix/store/7ahnjpa8apgkdksds020aahqgybwq8fj-python3.13-robotframework-databaselibrary-2.4.1 \
  /nix/store/wkqnny5cr2k1cvgzx87g6kd0r882j9y8-python3.13-robotframework-assertion-engine-5.0.1-dist \
  /nix/store/9kpmzqyd8fnvyxf92b9rl8czd7nzmb2y-python3.14-robotframework-databaselibrary-2.4.1 \
  /nix/store/2lh72vshm3wmld55p06cf712zdggzzbl-python3.13-robotframework-assertion-engine-5.0.1 \
  /nix/store/ghfdy7zwsw7y1y0x4wbi0vligphx3hsh-python3.13-robotframework-databaselibrary-2.4.1-dist \
  /nix/store/z9ill2a71vjci5yh393rmp2s42jxmhhw-python3.14-robotframework-databaselibrary-2.4.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2080axpv5ay1w81zfhzm07saw8sgx395-python3.14-robotframework-databaselibrary-2.4.1-dist \
  /nix/store/4gm87c1hgz51qh1nq961gwrfdp03ngi2-python3.14-robotframework-assertion-engine-5.0.1 \
  /nix/store/d6r6djjzj6a45nz5bm6gcff9m797ckwf-python3.13-robotframework-assertion-engine-5.0.1-dist \
  /nix/store/932gx16kmb10ia35n1h6p2cfr1j4fnif-python3.13-robotframework-databaselibrary-2.4.1 \
  /nix/store/apxazi4lvgvw4z6bkim0m96zgim5ia5d-python3.13-robotframework-databaselibrary-2.4.1-dist \
  /nix/store/23kk5k18b3nhxbfzlnwyldjygai6mdqs-python3.13-robotframework-assertion-engine-5.0.1 \
  /nix/store/m32mpdm478vnwn6vcqcyplwhjcjs1m1b-python3.14-robotframework-assertion-engine-5.0.1-dist \
  /nix/store/q6dv67s3zymjgm2345ccvq05clgbs9as-python3.14-robotframework-databaselibrary-2.4.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q89arsdxflsp9dgywnkablhgf4dhnqpm-python3.13-robotframework-assertion-engine-5.0.1-dist \
  /nix/store/j90vq5jg9f0sd02v1139kf55nzxwpm93-python3.13-robotframework-assertion-engine-5.0.1 \
  /nix/store/yf7ncyx6bvqqw1ypmgiwvwjl7d9zrq78-python3.14-robotframework-assertion-engine-5.0.1 \
  /nix/store/gijyw94nqdb6l7ch6xw4izga1qpjab61-python3.14-robotframework-databaselibrary-2.4.1 \
  /nix/store/r49wyw2s4f9cfv2cq1n55814dm1mki4m-python3.13-robotframework-databaselibrary-2.4.1-dist \
  /nix/store/0ci2iv9azdq52ji0j1mdmcvqgjqvq17r-python3.14-robotframework-assertion-engine-5.0.1-dist \
  /nix/store/jhfn8n4cddqpxsrhgmhn8m7ikry18ig1-python3.13-robotframework-databaselibrary-2.4.1 \
  /nix/store/75is2vnyfz1h3dsfqgwh5q3xgc2cyy46-python3.14-robotframework-databaselibrary-2.4.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.robotframework-assertion-engine
- python313Packages.robotframework-databaselibrary
- python314Packages.robotframework-assertion-engine
- python314Packages.robotframework-databaselibrary

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.robotframework-assertion-engine
- python313Packages.robotframework-databaselibrary
- python314Packages.robotframework-assertion-engine
- python314Packages.robotframework-databaselibrary

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.robotframework-assertion-engine
- python313Packages.robotframework-databaselibrary
- python314Packages.robotframework-assertion-engine
- python314Packages.robotframework-databaselibrary
