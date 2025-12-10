From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] radicle-ci-broker: 0.23.0 -> 0.24.0
Date: Wed, 10 Dec 2025 06:05:04 +0000
Message-ID: <469506.c3635534656@nixpkgs.nixlore.dev>
In-Reply-To: <469506@nixpkgs.nixlore.dev>
References: <469506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469506#issuecomment-3635534656
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 469506 -a nixosTests.radicle-ci-broker`
Commit: [`98dafceed183eb618157a03c3db7e987244fa31b`](https://github.com/NixOS/nixpkgs/commit/98dafceed183eb618157a03c3db7e987244fa31b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/98dafceed183eb618157a03c3db7e987244fa31b..pull/469506/head))
Merge: [`8f5658970a69c66bd647c193d471a822251b37cd`](https://github.com/NixOS/nixpkgs/commit/8f5658970a69c66bd647c193d471a822251b37cd)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20088867700

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469506-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/xqmpris0r5v911ykj9rr32c56ypmsy03-vm-test-run-radicle-ci-broker \
  /nix/store/f6ibchz200vys9qh19b1q25559mhqg1y-radicle-ci-broker-0.24.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469506-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/k73rs0xa1kfyhx2cw0vy1dmdjrvn6ar3-radicle-ci-broker-0.24.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-469506-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1i3qiwzis5qii9pg7qj59pqdmdpq1vsn-radicle-ci-broker-0.24.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-469506-aarch64-darwin \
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
