From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] glitchtip: 6.1.6 -> 6.1.8
Date: Fri, 12 Jun 2026 12:01:06 +0000
Message-ID: <531012.c4691072311@nixpkgs.nixlore.dev>
In-Reply-To: <531012@nixpkgs.nixlore.dev>
References: <531012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531012#issuecomment-4691072311
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`feda3ef`](https://github.com/Defelo/nixpkgs-review-gha/commit/feda3ef36fd99c4a0055d697fb32bb0565b852cd))

Command: `nixpkgs-review pr 531012 -a glitchtip.tests`
Commit: [`427084383937c61536f399a062638b9e4a804ada`](https://github.com/NixOS/nixpkgs/commit/427084383937c61536f399a062638b9e4a804ada) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/427084383937c61536f399a062638b9e4a804ada..pull/531012/head))
Merge: [`9c9e7f8c34ab154ac9af7834508b0610ac14c408`](https://github.com/NixOS/nixpkgs/commit/9c9e7f8c34ab154ac9af7834508b0610ac14c408)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/27414089222/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fdd4a3ffriylsp5dak9xk86nx5z1xnh3-glitchtip-6.1.8 \
  /nix/store/b07xasdwxhmpvxcfnqxbaphblzqx8v1p-vm-test-run-glitchtip
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wd4n3l32amn8zhbvmw98bwjwrz0xryp4-glitchtip-6.1.8
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- glitchtip
- glitchtip.tests.glitchtip

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- glitchtip
:grey_question: 1 package not supported on this runner:

- glitchtip.tests.glitchtip
