From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radicle-node: 1.9.1 -> 1.10.0; radicle-node-unstable: 1.10.0-rc.2 -> 1.10.0
Date: Wed, 05 Aug 2026 18:31:23 +0000
Message-ID: <549597.c5195725535@nixpkgs.nixlore.dev>
In-Reply-To: <549597@nixpkgs.nixlore.dev>
References: <549597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549597#issuecomment-5195725535
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dbaa56f`](https://github.com/Defelo/nixpkgs-review-gha/commit/dbaa56fa0dbcda75a707627de7585c08e329f9c9))

Command: `nixpkgs-review pr 549597 -a radicle-node.tests -a radicle-node-unstable.tests`
Commit: [`8de25656988391724189802ec4ed03e397543cc2`](https://github.com/NixOS/nixpkgs/commit/8de25656988391724189802ec4ed03e397543cc2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8de25656988391724189802ec4ed03e397543cc2..pull/549597/head))
Merge: [`5454810594c17f779d97852d6ec1ae0d1a964ce9`](https://github.com/NixOS/nixpkgs/commit/5454810594c17f779d97852d6ec1ae0d1a964ce9)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/31029026427/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/shkzr2lvy0s57j7q1fk87k2rz51mvspk-radicle-ci-broker-0.30.0 \
  /nix/store/4ppbjm5aq2cf9fqjcdagf771f7glvsvv-radicle-node-basic-test \
  /nix/store/y1m0hqb8v8d0gc44kpgjm6jhh4xpcc9p-radicle-tui-0.7.0 \
  /nix/store/mzlyvgqsh5f76p4s1plkw4dyipcylyg0-vm-test-run-radicle-ci-broker \
  /nix/store/yxy4ygsrl0kjz68yqdbj41gsn98gvzsl-radicle-job-0.6.0 \
  /nix/store/k5cdj85dsjnmc7wdsh1vjwzyqhh9qwvb-radicle-native-ci-0.14.0 \
  /nix/store/03bk000g5mwk245pa8n6k4w7amn837wh-radicle-desktop-0.14.0 \
  /nix/store/m7v5wzi0p6941jjiasbf5i16abf91n3l-vm-test-run-radicle \
  /nix/store/d6wzgrjkh0r4q8c8fw7r7chmzpvyjla0-radicle-node-1.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/abylr36jpmqcysh9vjm4r3zsmfmzx5sj-radicle-node-basic-test \
  /nix/store/56z7gdlsm8j4pckr9j2gcabb0y83scyl-radicle-job-0.6.0 \
  /nix/store/6l406rgdcq2rfsh70b1kxicx5a6851gd-radicle-node-1.10.0 \
  /nix/store/z4ncpdw3fa251f30bs9p6vxrr85q84hd-radicle-native-ci-0.14.0 \
  /nix/store/9x7ap05d5bkkiaaygb3nbx0njndlxzws-radicle-desktop-0.14.0 \
  /nix/store/0295km29zbm2fimz2pambjslhzb4c5km-radicle-tui-0.7.0 \
  /nix/store/hlpsnczjlqp787w4wrnad6sw1gbymz13-radicle-ci-broker-0.30.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6is99d62zz2vr2b4frsp865s7s7xc42n-radicle-ci-broker-0.30.0 \
  /nix/store/g169a9whq9sqimxdr2yqr3p0pknxqly7-radicle-native-ci-0.14.0 \
  /nix/store/bg83p8c8a4v6n4a08z8qxadrxffnqnyv-radicle-node-1.10.0 \
  /nix/store/8qqkmq7dq04y1k33abqrjl5qkhk97bzd-radicle-job-0.6.0 \
  /nix/store/z51lq9v3s9p534h79nwbl42rjpv7v1bl-radicle-tui-0.7.0 \
  /nix/store/v6jjdf7my9x59jsyw92043ki4zqvnwaq-radicle-node-basic-test \
  /nix/store/mn0dh8glm4am433rc3q7vyxm5pxm0gk6-radicle-desktop-0.14.0
```
---
### `x86_64-linux`
:white_check_mark: 9 packages built:

- radicle-ci-broker
- radicle-desktop
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)
- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
- radicle-node.tests.ci-broker (radicle-node-unstable.tests.ci-broker)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)
- radicle-tui

---
### `aarch64-linux`
:white_check_mark: 7 packages built:

- radicle-ci-broker
- radicle-desktop
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)
- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
- radicle-tui
:grey_question: 2 packages not supported on this runner:

- radicle-node.tests.ci-broker (radicle-node-unstable.tests.ci-broker)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 7 packages built:

- radicle-ci-broker
- radicle-desktop
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)
- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
- radicle-tui
:grey_question: 2 packages not supported on this runner:

- radicle-node.tests.ci-broker (radicle-node-unstable.tests.ci-broker)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)
