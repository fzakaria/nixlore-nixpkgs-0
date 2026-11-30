From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uiua-unstable: 0.19.1 -> 0.20.0-dev.2
Date: Mon, 30 Nov 2026 10:48:05 +0000
Message-ID: <595496.c7276096579@nixpkgs.nixlore.dev>
In-Reply-To: <595496@nixpkgs.nixlore.dev>
References: <595496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595496#issuecomment-7276096579
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8acb5d7`](https://github.com/Defelo/nixpkgs-review-gha/commit/8acb5d7333171c56870e27ef5bbd1323c5b8b396))

Command: `nixpkgs-review pr 595496 --tests`
Commit: [`509ad425a27eb18782adaf6d31afd987634c2ff2`](https://github.com/NixOS/nixpkgs/commit/509ad425a27eb18782adaf6d31afd987634c2ff2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/509ad425a27eb18782adaf6d31afd987634c2ff2..pull/595496/head))
Merge: [`1684a394d1cf01191b7bc701c1e51210ee66dc71`](https://github.com/NixOS/nixpkgs/commit/1684a394d1cf01191b7bc701c1e51210ee66dc71)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/46398070511/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6kgihjmzizyqsvgsbcv1hk1n3fsxbywh-uiua-test-run \
  /nix/store/vnxw6skbzl1ya2ffqpccwjg0pbnlamni-uiua-0.19.1 \
  /nix/store/g41myxsq3kpx21m0i1gzkrnrwq7bsj55-uiua-0.20.0-dev.2 \
  /nix/store/q9vpc2bjw2s2q14bsljjqxfkd0qbhih0-uiua-test-run
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wgcmrj07zclrgh0wa3ayg5k9hw0nggjn-uiua-0.19.1 \
  /nix/store/d8kvhzc6hkicr95i1r4p5g9bkzmkkkxn-uiua-test-run \
  /nix/store/2wj4v2nbrm49ggkkn0r1i9xq6nxxyb05-uiua-test-run \
  /nix/store/dbfrmlkq85ki3hfw70fggbrsv1byxhi5-uiua-0.20.0-dev.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/d84xccf0grmcdwmgpbf11z0i50v7gvbq-uiua-test-run \
  /nix/store/nvvj552scc4qr6wd1m83g055hbq56ann-uiua-0.20.0-dev.2 \
  /nix/store/p8jnvj7wjm2f6an7hc7dv7b4jgzvzi9p-uiua-test-run \
  /nix/store/rgc500qmpdkm2r5qmwrwsfnh1qpw2kqq-uiua-0.19.1
```
---
### `x86_64-linux`
:white_check_mark: 2 tests built:

- uiua.tests.run
- uiua-unstable.tests.run
:white_check_mark: 2 packages built:

- uiua
- uiua-unstable

---
### `aarch64-linux`
:white_check_mark: 2 tests built:

- uiua.tests.run
- uiua-unstable.tests.run
:white_check_mark: 2 packages built:

- uiua
- uiua-unstable

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 tests built:

- uiua-unstable.tests.run
- uiua.tests.run
:white_check_mark: 2 packages built:

- uiua
- uiua-unstable
