From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.coiled: 1.134.1 -> 1.135.1
Date: Sun, 14 Jun 2026 08:42:33 +0000
Message-ID: <531580.c4701222506@nixpkgs.nixlore.dev>
In-Reply-To: <531580@nixpkgs.nixlore.dev>
References: <531580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531580#issuecomment-4701222506
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531580`
Commit: [`ee2773e99490979d402f3f7b5f58ef8e6ccc4015`](https://github.com/NixOS/nixpkgs/commit/ee2773e99490979d402f3f7b5f58ef8e6ccc4015) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ee2773e99490979d402f3f7b5f58ef8e6ccc4015..pull/531580/head))
Merge: [`d6dcf496331909216eb588a69a587535d446dbe9`](https://github.com/NixOS/nixpkgs/commit/d6dcf496331909216eb588a69a587535d446dbe9)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27493454575/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/b9da5smspb75s7yhdcda19cp7qyq99b2-python3.13-coiled-1.135.0-dist \
  /nix/store/ja6qadaqy43glj0mmzkgybqq7wkqyfn2-python3.13-coiled-1.135.0 \
  /nix/store/3nkiygbzg1dadzmv892i32lr35zd47n2-python3.14-coiled-1.135.0 \
  /nix/store/msjz3838db5r92avjgfkrmjb2q72haib-python3.14-coiled-1.135.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/6s2s2grp5zwsgfr3zbgqs45cvx9mkk19-python3.13-coiled-1.135.0 \
  /nix/store/g5scq3ply38j2fqvvy115sdc5kppn5ig-python3.14-coiled-1.135.0 \
  /nix/store/zr5pvy8i6aar87pw0ag4ckcc3cpp86yb-python3.14-coiled-1.135.0-dist \
  /nix/store/az89vbbw13b2djf9a09jdq7sadb24n8s-python3.13-coiled-1.135.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/y0sj5nfxfhsz8m7j70s0qgz5vc88jqnq-python3.14-coiled-1.135.0 \
  /nix/store/vnhya0l50mrf3apyjyh50qwdp5sjg8qr-python3.14-coiled-1.135.0-dist \
  /nix/store/zy336xlrdba7jlgdljv4rsr5lk9hjp5w-python3.13-coiled-1.135.0 \
  /nix/store/md34qx6g587w5farf282qqj99aghpp53-python3.13-coiled-1.135.0-dist
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- python313Packages.coiled
- python314Packages.coiled

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- python313Packages.coiled
- python314Packages.coiled

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- python313Packages.coiled
- python314Packages.coiled
