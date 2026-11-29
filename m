From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-expand: 1.0.127 -> 1.0.128
Date: Sun, 29 Nov 2026 11:19:57 +0000
Message-ID: <594944.c7255038393@nixpkgs.nixlore.dev>
In-Reply-To: <594944@nixpkgs.nixlore.dev>
References: <594944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594944#issuecomment-7255038393
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8acb5d7`](https://github.com/Defelo/nixpkgs-review-gha/commit/8acb5d7333171c56870e27ef5bbd1323c5b8b396))

Command: `nixpkgs-review pr 594944 --tests`
Commit: [`c57beb31e2f77628f1355073459ad6b83c04e393`](https://github.com/NixOS/nixpkgs/commit/c57beb31e2f77628f1355073459ad6b83c04e393) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c57beb31e2f77628f1355073459ad6b83c04e393..pull/594944/head))
Merge: [`87a5f8d47b0207ad5f90a7cfae4623f493a6ba01`](https://github.com/NixOS/nixpkgs/commit/87a5f8d47b0207ad5f90a7cfae4623f493a6ba01)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/46254447976/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3majs37nsr9lnwclbhw26kf2qwfvf9nk-fluffychat-web-2.11.5-pubcache \
  /nix/store/qjbryhd0vp82svi38pih3sk84vq8xzwp-rustdesk-1.5.0-pubcache \
  /nix/store/bilaz52qwimiqhrf3bvp58zb7bwmldgc-cargo-expand-1.0.128 \
  /nix/store/v282q0xpmj9z3r47kyy1za1b0cjzv726-rustdesk-1.5.0 \
  /nix/store/ay17v1mw2yf58wiqw5xan0gfys3hv77g-flutter_rust_bridge_codegen-2.13.0 \
  /nix/store/0wdcr211giqy7ng3b077fh42nhmg9v24-rustdesk-1.5.0-debug \
  /nix/store/vj5m82dbv5qyh69ps0vzghf6igik3p19-irust-1.77.1 \
  /nix/store/8wr2pnysw53bxw7rdqfi3lz7pdfm6f7p-fluffychat-web-2.11.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9cb0rml9n7maramhczwnhm2azb5kljav-fluffychat-web-2.11.5 \
  /nix/store/bbmn9xnh1bbmwainlgxri3n3glblrc8w-rustdesk-1.5.0-pubcache \
  /nix/store/139ncda39i4a77f1jd0bx1kc7l8hisl7-cargo-expand-1.0.128 \
  /nix/store/aa91m4b06mcbkifdk7wfqp80wk6xh7bc-rustdesk-1.5.0-debug \
  /nix/store/7qkm075rarifa4lsc4kvvsy6z62gp0cx-rustdesk-1.5.0 \
  /nix/store/bz5jq8zffl51zar7cax02nfdh2jh0aa4-flutter_rust_bridge_codegen-2.13.0 \
  /nix/store/0wgdg3yh63rdwbg3w9sf0fqlvx1rw4g6-irust-1.77.1 \
  /nix/store/w3gjsmmnspmayng6g8ma2c5v2n3b98z7-fluffychat-web-2.11.5-pubcache
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rvx7fdpyapwqw2kk7fgb6ym2d9hz3c7r-cargo-expand-1.0.128 \
  /nix/store/vyab1acl3j6475l9916qbzym21ljizbf-flutter_rust_bridge_codegen-2.13.0 \
  /nix/store/466ls87rfsjxz90m6mrz5rxbzxrikd3q-irust-1.77.1
```
---
### `x86_64-linux`
:white_check_mark: 5 packages built:

- cargo-expand
- flutter_rust_bridge_codegen
- irust
- fluffychat-web
- rustdesk-flutter

---
### `aarch64-linux`
:white_check_mark: 5 packages built:

- cargo-expand
- flutter_rust_bridge_codegen
- irust
- fluffychat-web
- rustdesk-flutter

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- cargo-expand
- flutter_rust_bridge_codegen
- irust
