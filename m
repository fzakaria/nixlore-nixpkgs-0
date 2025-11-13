From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-ci-broker: 0.21.0 -> 0.22.0
Date: Thu, 13 Nov 2025 12:12:26 +0000
Message-ID: <461176.c3527530647@nixpkgs.nixlore.dev>
In-Reply-To: <461176@nixpkgs.nixlore.dev>
References: <461176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461176#issuecomment-3527530647
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461176 -a nixosTests.radicle-ci-broker`
Commit: [`910abb155579ca9ed5b5be40f3617fee6547c2c0`](https://github.com/NixOS/nixpkgs/commit/910abb155579ca9ed5b5be40f3617fee6547c2c0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/910abb155579ca9ed5b5be40f3617fee6547c2c0..pull/461176/head))
Merge: [`a1c3a2fe9dfdee5c5c47f795bd8e560c757ca3be`](https://github.com/NixOS/nixpkgs/commit/a1c3a2fe9dfdee5c5c47f795bd8e560c757ca3be)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19330435692

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461176-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2w9gfnhrm4yp9g1gamx52xgw5fhzdm9d-vm-test-run-radicle-ci-broker \
  /nix/store/hhdwyan24l369l82898j05c82i70jzjl-radicle-ci-broker-0.22.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461176-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3igpfqfsci8xkzqhlhjvkj6z35qa09mk-radicle-ci-broker-0.22.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-461176-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/70axn4wr0d7fvarsqzy350kzjhbyswrn-radicle-ci-broker-0.22.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-461176-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/p4ywgba8q8lwgigfa0csi9ajlkpqdnc5-radicle-ci-broker-0.22.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.radicle-ci-broker

  :white_check_mark: 1 package built:

- radicle-ci-broker

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- radicle-ci-broker

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- radicle-ci-broker

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 1 package built:

- radicle-ci-broker

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker
