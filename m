From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uiua{,-unstable}: 0.17.2 -> 0.17.3
Date: Wed, 08 Oct 2025 15:26:56 +0000
Message-ID: <449961.c3382104733@nixpkgs.nixlore.dev>
In-Reply-To: <449961@nixpkgs.nixlore.dev>
References: <449961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449961#issuecomment-3382104733
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449961 -a uiua.tests -a uiua-unstable.tests`
Commit: [`bcc03489ba50a67f82b85eb391ac341cb1721e2c`](https://github.com/NixOS/nixpkgs/commit/bcc03489ba50a67f82b85eb391ac341cb1721e2c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bcc03489ba50a67f82b85eb391ac341cb1721e2c..pull/449961/head))
Merge: [`ffe88f1b57f43521b7579a42aba9ca7d1462cc03`](https://github.com/NixOS/nixpkgs/commit/ffe88f1b57f43521b7579a42aba9ca7d1462cc03)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18348868854

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-449961-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1nnsk34cysp79lab3y1v9vpjpvz21iwr-uiua-0.17.3 \
  /nix/store/q0m8kiy3wlmpfmnjhlhdz25xmws2iplj-uiua-test-run \
  /nix/store/s93nvv7zg0kkdlnark7g0wmw056v0ms0-uiua386-0.17.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-449961-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/s2lacy4757375vzjam86ig4nhc84xsrv-uiua-0.17.3 \
  /nix/store/7hw3s5j3z4mvxkf50510dh1492kv5krk-uiua-test-run \
  /nix/store/dlr0x94arphm8nx50i685c475yyb5kxy-uiua386-0.17.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-449961-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ccq3yfqpcwsr7dz53102vi8i2r8hdh3a-uiua-0.17.3 \
  /nix/store/dr5kf9hjsfk2nryc5marq8khi8m0y53m-uiua-test-run \
  /nix/store/2f3lx0ak0r211jn1mk7xf6ciyrdf5i1d-uiua386-0.17.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-449961-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4shs0w803vpzdjgy5nly9k57mm087s59-uiua-0.17.3 \
  /nix/store/dv2yzsgfh2wpilx76yhiv92jdv5p5nl9-uiua-test-run \
  /nix/store/1msiqj9dmqzcdfzv9zcn0yhdpds32wbd-uiua386-0.17.3
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- uiua (uiua-unstable)
- uiua.tests.run (uiua-unstable.tests.run)
- uiua386

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- uiua (uiua-unstable)
- uiua.tests.run (uiua-unstable.tests.run)
- uiua386

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- uiua (uiua-unstable)
- uiua.tests.run (uiua-unstable.tests.run)
- uiua386

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- uiua (uiua-unstable)
- uiua.tests.run (uiua-unstable.tests.run)
- uiua386
