From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-ci-broker: 0.28.0 -> 0.28.1
Date: Tue, 02 Jun 2026 12:45:45 +0000
Message-ID: <527098.c4602504198@nixpkgs.nixlore.dev>
In-Reply-To: <527098@nixpkgs.nixlore.dev>
References: <527098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527098#issuecomment-4602504198
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bdf0f02`](https://github.com/Defelo/nixpkgs-review-gha/commit/bdf0f024cc413fc2ba867546a4fbe5b0f393a880))

Command: `nixpkgs-review pr 527098 -a nixosTests.radicle-ci-broker`
Commit: [`a6548b331ca524f8bf2fb13448bbfafbea7efb7d`](https://github.com/NixOS/nixpkgs/commit/a6548b331ca524f8bf2fb13448bbfafbea7efb7d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a6548b331ca524f8bf2fb13448bbfafbea7efb7d..pull/527098/head))
Merge: [`84ce6b70f38f4a0944db4e2cb1d8f88f2e4e2e9c`](https://github.com/NixOS/nixpkgs/commit/84ce6b70f38f4a0944db4e2cb1d8f88f2e4e2e9c)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/26819900326

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/r1akgarxqrlj7m10wvqc8wmz3dxqnpiw-radicle-ci-broker-0.28.1 \
  /nix/store/j3981gcs4axs40szldxhgmncnxc8y777-vm-test-run-radicle-ci-broker
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6sffjyqwfc2m4z5vmya7rvvw5859wd97-radicle-ci-broker-0.28.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/b31bzagwkkb07cdaqdbnz71q9zjhz9gl-radicle-ci-broker-0.28.1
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
