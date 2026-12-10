From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] obfs4: 0.10.0 -> 0.10.1
Date: Thu, 10 Dec 2026 20:40:01 +0000
Message-ID: <600478.c7599776272@nixpkgs.nixlore.dev>
In-Reply-To: <600478@nixpkgs.nixlore.dev>
References: <600478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600478#issuecomment-7599776272
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`4a3b94c`](https://github.com/Defelo/nixpkgs-review-gha/commit/4a3b94c280cebb0175f6d7e61f71aafdeeb2e95f))

Command: `nixpkgs-review pr 600478 --tests`
Commit: [`530db630fbd72e99272607d464f2d649784c9a19`](https://github.com/NixOS/nixpkgs/commit/530db630fbd72e99272607d464f2d649784c9a19) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/530db630fbd72e99272607d464f2d649784c9a19..pull/600478/head))
Merge: [`e572fe192ad3f4d8df34370e7e25db887115154a`](https://github.com/NixOS/nixpkgs/commit/e572fe192ad3f4d8df34370e7e25db887115154a)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/48641473897/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1qv0iaqglsd0qpsq5njj1xcwqppv9pa7-tractor-5.2.0-dist \
  /nix/store/sjjiygcx58wzibdgnjjwk5jy13vc4plw-carburetor-5.1.1 \
  /nix/store/sza0ngdq1zink83amwk8z1fgml69x6qk-onionshare-cli-2.7.2 \
  /nix/store/y503v5j0yxvlrfab0gska19xfqy17qqw-onionshare-cli-2.7.2-dist \
  /nix/store/6hmlnxri47wg29gbh89xshky6c79v21z-onionshare-2.7.2 \
  /nix/store/dk8shp36q7gmn69kkxg43d9g0xh2irq4-z-library-desktop-3.2.1 \
  /nix/store/83gwjvmvqds9d841gdag3aaxf26q8483-ivpn-ui-3.16.1 \
  /nix/store/05sy9ynj4w0zj5pawn4zqbd2b7hj7ygv-onionshare-2.7.2-dist \
  /nix/store/qkr3j6pfmjfrsqyg1ngylaqjps5h641b-ivpn-service-3.16.1 \
  /nix/store/8z8hw7v39mxfx0611wahmfx2ddd4rhz2-tractor-5.2.0 \
  /nix/store/wdygk2crl37f7naihxiyrdnhbzzkyhgj-obfs4-0.10.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/l6k8qi50l9if1jfy3an76kz2m6zg0f82-tractor-5.2.0-dist \
  /nix/store/i6pribmdk2ck86m5l0dd62ky1pfvvg6r-obfs4-0.10.1 \
  /nix/store/8szz6fwk2p079r9xbdcy3f75bxg898xf-carburetor-5.1.1 \
  /nix/store/yhijy51n81gcj3gd61w98ahjzij1rgyi-onionshare-2.7.2-dist \
  /nix/store/y4d4ckmxdh0vi6gjhrk6m8vzr4hw6dz2-onionshare-2.7.2 \
  /nix/store/d4v9y03q8flqw3811ychava24vlrb3y9-z-library-desktop-3.2.1 \
  /nix/store/a1c7iwy2zqfjrhkh9q3c0lcksq2rw7ji-ivpn-service-3.16.1 \
  /nix/store/vcpm06c225wsx3crf7005a5xkj3wmk1w-tractor-5.2.0 \
  /nix/store/a1gm06k0harxin0xdf4qvzl8z3fpcwkc-onionshare-cli-2.7.2-dist \
  /nix/store/8ayrgv04754mr34izb5qhk41f8103w8b-onionshare-cli-2.7.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bwimrbq22nqpddn0bb38m9r325dql55n-onionshare-cli-2.7.2-dist \
  /nix/store/nkqc9fpnry1b8aga5v6bgi96rcfx840r-onionshare-cli-2.7.2 \
  /nix/store/b9xkdmvl5r1mgmc3af409yvzrplpcyj1-obfs4-0.10.1
```
---
### `x86_64-linux`
:white_check_mark: 8 packages built:

- ivpn-service
- obfs4
- onionshare
- onionshare-gui (onionshare.tests.onionshare-gui)
- tractor
- carburetor
- ivpn-ui
- z-library-desktop

---
### `aarch64-linux`
:white_check_mark: 7 packages built:

- obfs4
- ivpn-service
- onionshare
- carburetor
- tractor
- onionshare-gui (onionshare.tests.onionshare-gui)
- z-library-desktop

---
### `aarch64-darwin` (sandbox = relaxed)
:fast_forward: 1 package marked as broken and skipped:

- onionshare.tests.onionshare-gui
:white_check_mark: 2 packages built:

- obfs4
- onionshare
