From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ultralytics: fix build
Date: Wed, 29 Jul 2026 00:11:53 +0000
Message-ID: <546514.c5111157538@nixpkgs.nixlore.dev>
In-Reply-To: <546514@nixpkgs.nixlore.dev>
References: <546514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546514#issuecomment-5111157538
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 546514`
Commit: [`b498bb02f1631e06caa56d5c5efc65a2ce573116`](https://github.com/NixOS/nixpkgs/commit/b498bb02f1631e06caa56d5c5efc65a2ce573116) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b498bb02f1631e06caa56d5c5efc65a2ce573116..pull/546514/head))
Merge: [`e45caebdf8a424a4ac2a87d1f7085dbf8ee45f98`](https://github.com/NixOS/nixpkgs/commit/e45caebdf8a424a4ac2a87d1f7085dbf8ee45f98)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/30410145559/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/nz4h4kz76yxsd78ldsadfsycx2mmkbp9-python3.14-ultralytics-8.4.51-dist \
  /nix/store/cy8rbc002nbxz26s61gn6ddkf7s06k55-python3.14-ultralytics-8.4.51 \
  /nix/store/18z2rkrv4z3rjl6sb33rw0i6mh032rir-python3.14-ultralytics-8.4.51-dist \
  /nix/store/hwqv4llld0vhbrrbahv7p0892j3jscja-python3.13-ultralytics-8.4.51 \
  /nix/store/ygjf0x1phhp12wfbc641xlw9k5kfca4f-python3.14-ultralytics-8.4.51 \
  /nix/store/jbyjx2ipakqraxxv91m1di63kv3x60ky-python3.13-ultralytics-8.4.51-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/ws4a286yhv584lvw5h032x4m90wd3p30-python3.14-ultralytics-8.4.51-dist \
  /nix/store/n50yihc6qv3a826gl3lgk45w1zdnkngn-python3.13-ultralytics-8.4.51 \
  /nix/store/4drfq6hjl5yfbq0hkmbxkwsy5n0sfsb0-python3.14-ultralytics-8.4.51 \
  /nix/store/slxwr1s1lys6sp7ga529z7v4mdghhkdn-python3.14-ultralytics-8.4.51 \
  /nix/store/5s009xl5xvkvsj51v5m032dvr36awkcd-python3.13-ultralytics-8.4.51-dist \
  /nix/store/2mairldlhl32p96l8dr6202cx6qwjnjc-python3.14-ultralytics-8.4.51-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/y6inbskfjvpjg9w939cf256mn1gkb1v4-python3.14-ultralytics-8.4.51-dist \
  /nix/store/2c47q5f439bwfza5ir7v10sgzyjrgpxv-python3.14-ultralytics-8.4.51 \
  /nix/store/25487n1zvh38mxcr3a1mx9bpfs8c4hpl-python3.13-ultralytics-8.4.51-dist \
  /nix/store/9dbqf7i0rvksrf0g6rrhrnl970333k1z-python3.14-ultralytics-8.4.51 \
  /nix/store/bs7rs2agv6w1j2slf3hfds0xpl6xl86l-python3.13-ultralytics-8.4.51 \
  /nix/store/zgn3lvk10088wp55j9r87qkwk0b428al-python3.14-ultralytics-8.4.51-dist
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- python313Packages.ultralytics
- python314Packages.ultralytics
- ultralytics

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- python313Packages.ultralytics
- python314Packages.ultralytics
- ultralytics

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- python313Packages.ultralytics
- python314Packages.ultralytics
- ultralytics
