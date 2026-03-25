From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radicle-job: 0.5.1 -> 0.5.2, fetch from seed.radicle.xyz
Date: Wed, 25 Mar 2026 10:29:41 +0000
Message-ID: <503200.c4125409967@nixpkgs.nixlore.dev>
In-Reply-To: <503200@nixpkgs.nixlore.dev>
References: <503200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503200#issuecomment-4125409967
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503200 -a nixosTests.radicle-ci-broker`
Commit: [`31d9a26b34abaa99bb0f67ec19340a0082f8fb66`](https://github.com/NixOS/nixpkgs/commit/31d9a26b34abaa99bb0f67ec19340a0082f8fb66) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/31d9a26b34abaa99bb0f67ec19340a0082f8fb66..pull/503200/head))
Merge: [`29cc040bd0597d4154a895c78f06e6368634123d`](https://github.com/NixOS/nixpkgs/commit/29cc040bd0597d4154a895c78f06e6368634123d)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/23536086596

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503200-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/66l0pl9fbd47s8hrsk7hv3kiwwc3fzbs-vm-test-run-radicle-ci-broker \
  /nix/store/2p6s8bxdr07210aykhv9cg9innklqysd-radicle-job-0.5.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503200-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/q3lqdnm30hlln57m6aclmj71jiijxrdi-radicle-job-0.5.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-503200-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0si4zslbykv5mxm8y4qbnwsai9s787gp-radicle-job-0.5.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.radicle-ci-broker

  :white_check_mark: 1 package built:

- radicle-job

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- radicle-job

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- radicle-job

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker
