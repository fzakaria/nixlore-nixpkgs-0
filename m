From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] glance: 0.8.4 -> 0.8.5
Date: Thu, 04 Jun 2026 19:32:52 +0000
Message-ID: <528090.c4625457356@nixpkgs.nixlore.dev>
In-Reply-To: <528090@nixpkgs.nixlore.dev>
References: <528090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528090#issuecomment-4625457356
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`eef41a5`](https://github.com/Defelo/nixpkgs-review-gha/commit/eef41a54d59020b7a18e6a69f73a8c09ad888929))

Command: `nixpkgs-review pr 528090 -a glance.tests`
Commit: [`bd0cdc7b3373c9b9df2834ec8eb6dcefda0cc0b2`](https://github.com/NixOS/nixpkgs/commit/bd0cdc7b3373c9b9df2834ec8eb6dcefda0cc0b2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bd0cdc7b3373c9b9df2834ec8eb6dcefda0cc0b2..pull/528090/head))
Merge: [`6a981404a9f48cee716c7f9dfa3ac544b7a01775`](https://github.com/NixOS/nixpkgs/commit/6a981404a9f48cee716c7f9dfa3ac544b7a01775)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/26974454109

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fd3b5p7d7pzdg70fcr6jkjmk6vllzvhx-vm-test-run-glance \
  /nix/store/ign38qrd9c6cawpz0m81ayhhxqniqr3n-glance-0.8.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jr0qq91w5564fk02gz3w9pv8396p6n7n-glance-0.8.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dzknw2liv0fic9g8k3v7wxqi1acyi8f2-glance-0.8.5
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- glance
- glance.tests.service

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- glance
:grey_question: 1 package not supported on this runner:

- glance.tests.service

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- glance
:grey_question: 1 package not supported on this runner:

- glance.tests.service
