From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] radicle-ci-broker: 0.25.0 -> 0.26.0; radicle-job: 0.4.0 -> 0.5.1
Date: Fri, 06 Mar 2026 10:39:58 +0000
Message-ID: <497165.c4010955434@nixpkgs.nixlore.dev>
In-Reply-To: <497165@nixpkgs.nixlore.dev>
References: <497165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497165#issuecomment-4010955434
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 497165 -a nixosTests.radicle-ci-broker`
Commit: [`c418925f1e89f2bb5a38603fd0d155ef0ba86eab`](https://github.com/NixOS/nixpkgs/commit/c418925f1e89f2bb5a38603fd0d155ef0ba86eab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c418925f1e89f2bb5a38603fd0d155ef0ba86eab..pull/497165/head))
Merge: [`407fb2d188f43034666219f8028fff05d8fcf215`](https://github.com/NixOS/nixpkgs/commit/407fb2d188f43034666219f8028fff05d8fcf215)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/22759292244

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497165-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4mswslr33zpnbwx6mvs5y08p6y7a1f8x-vm-test-run-radicle-ci-broker \
  /nix/store/7s1s3j12a862i8j7sm8mqm8k7aldqs05-radicle-ci-broker-0.26.0 \
  /nix/store/z7kyycksbx8gsnyrrmwwyray7vr1z5qb-radicle-job-0.5.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497165-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wlhmbx137nm0pfnz3b599kcfhzlf3jxi-radicle-ci-broker-0.26.0 \
  /nix/store/rz0sa9qxas0g1vh76354x99aqaly4spa-radicle-job-0.5.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-497165-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gxpm06vmyzl79g38bzdir615b2vyp217-radicle-ci-broker-0.26.0 \
  /nix/store/qw9s8jv1dasbw05xny1yrxkzh8ga8nxc-radicle-job-0.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.radicle-ci-broker

  :white_check_mark: 2 packages built:

- radicle-ci-broker
- radicle-job

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- radicle-ci-broker
- radicle-job

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- radicle-ci-broker
- radicle-job

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker
