From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-ci-broker: 0.23.0 -> 0.24.0
Date: Tue, 09 Dec 2025 20:54:59 +0000
Message-ID: <469361.c3634249119@nixpkgs.nixlore.dev>
In-Reply-To: <469361@nixpkgs.nixlore.dev>
References: <469361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469361#issuecomment-3634249119
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 469361 -a nixosTests.radicle-ci-broker`
Commit: [`b727a45e533b04520086a07fb009b9483df516c9`](https://github.com/NixOS/nixpkgs/commit/b727a45e533b04520086a07fb009b9483df516c9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b727a45e533b04520086a07fb009b9483df516c9..pull/469361/head))
Merge: [`599ad83aae14797352b706809f209133d341d623`](https://github.com/NixOS/nixpkgs/commit/599ad83aae14797352b706809f209133d341d623)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20077714479

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469361-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vywlvpd5ca5yajz2y98cywa1kjjmj6r2-vm-test-run-radicle-ci-broker \
  /nix/store/f6ibchz200vys9qh19b1q25559mhqg1y-radicle-ci-broker-0.24.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469361-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/k73rs0xa1kfyhx2cw0vy1dmdjrvn6ar3-radicle-ci-broker-0.24.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-469361-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1i3qiwzis5qii9pg7qj59pqdmdpq1vsn-radicle-ci-broker-0.24.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-469361-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zjjk7bw4yb75nni4wwc741j0fmfdb060-radicle-ci-broker-0.24.0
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
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- radicle-ci-broker

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- radicle-ci-broker

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker
