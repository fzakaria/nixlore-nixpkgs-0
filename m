From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: 2.55.0 -> 2.55.1
Date: Tue, 18 Nov 2025 11:58:40 +0000
Message-ID: <462792.c3547274704@nixpkgs.nixlore.dev>
In-Reply-To: <462792@nixpkgs.nixlore.dev>
References: <462792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462792#issuecomment-3547274704
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 462792`
Commit: [`4879d6a6d36c8d94c7d87d1ceb7fb08ef20a4425`](https://github.com/NixOS/nixpkgs/commit/4879d6a6d36c8d94c7d87d1ceb7fb08ef20a4425) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4879d6a6d36c8d94c7d87d1ceb7fb08ef20a4425..pull/462792/head))
Merge: [`b9956a79d8a6f261d552363a21c60afd57914e7a`](https://github.com/NixOS/nixpkgs/commit/b9956a79d8a6f261d552363a21c60afd57914e7a)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19464956014

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-462792-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/78bsfwfnvckd41i139ncmbbdrbhx2rwj-fastfetch-2.55.1 \
  /nix/store/ccxawwrag8n9qa5zpir0sk5k4jvvqhi4-fastfetch-2.55.1-man \
  /nix/store/dqjakw3aczj23fdcsvbr4qnw8fgy61lw-fastfetch-2.55.1 \
  /nix/store/hi5jca2v9liqdrabif5v72qy5ywrrfqx-fastfetch-2.55.1-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-462792-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/j93128l3s06bv7v5zgy491027dl4mpfs-fastfetch-2.55.1 \
  /nix/store/cbnhy4xwi6h2aszrfh0laqvrwka6mnav-fastfetch-2.55.1-man \
  /nix/store/q01b6wykspavh9incsx12jjdssch3rny-fastfetch-2.55.1 \
  /nix/store/vd87x3y4svjngbjcvf5hpgifh0mzyqbd-fastfetch-2.55.1-man
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-462792-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/59k1hfxvcjj2ya97vzca2ys5rgms1r0d-fastfetch-2.55.1 \
  /nix/store/wls45q8pji7645mc496cad9kcnfym8a0-fastfetch-2.55.1-man \
  /nix/store/g5brp0irarki7h7avc9vjsbrz4grnbxl-fastfetch-2.55.1 \
  /nix/store/qnn8zp956hcamgw75kds6prk010kl1pv-fastfetch-2.55.1-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-462792-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9624lb71vz5knbzpr8ib0vryl43xifsy-fastfetch-2.55.1 \
  /nix/store/wrrld38f0hc07xca6mnrj42vk4xxyhl6-fastfetch-2.55.1-man \
  /nix/store/w72flna09krim81b729ggnlwf4rz7ckx-fastfetch-2.55.1 \
  /nix/store/ic457rmxabl1qsn5c650qncck8rdjd58-fastfetch-2.55.1-man
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man
