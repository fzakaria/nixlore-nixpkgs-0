From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] radicle-ci-broker: 0.28.0 -> 0.28.1
Date: Tue, 02 Jun 2026 13:09:14 +0000
Message-ID: <527125.c4602694473@nixpkgs.nixlore.dev>
In-Reply-To: <527125@nixpkgs.nixlore.dev>
References: <527125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527125#issuecomment-4602694473
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f14a0cd`](https://github.com/Defelo/nixpkgs-review-gha/commit/f14a0cd3c4add9b58550ce78a172ee2a79ec414b))

Command: `nixpkgs-review pr 527125 -a nixosTests.radicle-ci-broker`
Commit: [`0e568375fb9ea7bdcb174237ecaff483ac6e9c68`](https://github.com/NixOS/nixpkgs/commit/0e568375fb9ea7bdcb174237ecaff483ac6e9c68) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0e568375fb9ea7bdcb174237ecaff483ac6e9c68..pull/527125/head))
Merge: [`e63f563d482bd67838145b1b3d87a582b57c4292`](https://github.com/NixOS/nixpkgs/commit/e63f563d482bd67838145b1b3d87a582b57c4292)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/26820965478

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ng63ryzi5y2rc38asyaycl5pbqvm2vl0-radicle-ci-broker-0.28.1 \
  /nix/store/c8767c2hagl5rbjrminlzvr6506xm5f1-vm-test-run-radicle-ci-broker
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/n3ys23491di6i681wxasfracifp1hi2y-radicle-ci-broker-0.28.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vzmjc1jz1q2g3cf9zsslv58yplkjwp0f-radicle-ci-broker-0.28.1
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

  :grey_question: 1 package not supported on this runner:

- nixosTests.radicle-ci-broker

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- radicle-ci-broker

  :grey_question: 1 package not supported on this runner:

- nixosTests.radicle-ci-broker
