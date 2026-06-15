From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renode-dts2repl: 0-unstable-2026-05-28 -> 0-unstable-2026-06-08
Date: Mon, 15 Jun 2026 05:39:29 +0000
Message-ID: <531879.c4704896000@nixpkgs.nixlore.dev>
In-Reply-To: <531879@nixpkgs.nixlore.dev>
References: <531879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531879#issuecomment-4704896000
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 531879`
Commit: [`0bbca7411153835ff74c2da4b6bdb8917f159d23`](https://github.com/NixOS/nixpkgs/commit/0bbca7411153835ff74c2da4b6bdb8917f159d23) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0bbca7411153835ff74c2da4b6bdb8917f159d23..pull/531879/head))
Merge: [`a8ef601fac5bb14da6dad195feb8f103fc71c8df`](https://github.com/NixOS/nixpkgs/commit/a8ef601fac5bb14da6dad195feb8f103fc71c8df)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27526151932/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/sk1v36a77a4ka9wpzm5bl8d3ic34b2wi-renode-dts2repl-0-unstable-2026-06-08-dist \
  /nix/store/1164m2g7f41fd3s849fkb3iqjss6fpzc-renode-dts2repl-0-unstable-2026-06-08
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/gxww2zc7zkchzssf7iisc8z82fn8g105-renode-dts2repl-0-unstable-2026-06-08-dist \
  /nix/store/i223i6ldppam5m99bncyh90by6ylz2b5-renode-dts2repl-0-unstable-2026-06-08
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/yi90wh6dvkvjd2g462b4mq86l28ykhz8-renode-dts2repl-0-unstable-2026-06-08 \
  /nix/store/fm8gakzhqmv4f3sxp863p959f93slxlw-renode-dts2repl-0-unstable-2026-06-08-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/jy9ycv8khv3a9wwx9wr8brjcc6mpqpjl-renode-dts2repl-0-unstable-2026-06-08-dist \
  /nix/store/kraj3hnwh18i9iqzgqcldnxy3jw5q64m-renode-dts2repl-0-unstable-2026-06-08
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- renode-dts2repl

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- renode-dts2repl

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- renode-dts2repl

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- renode-dts2repl
