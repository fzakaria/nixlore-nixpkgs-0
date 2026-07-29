From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] chhoto-url: 7.4.10 -> 7.5.0
Date: Wed, 29 Jul 2026 09:08:45 +0000
Message-ID: <547009.c5115519393@nixpkgs.nixlore.dev>
In-Reply-To: <547009@nixpkgs.nixlore.dev>
References: <547009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547009#issuecomment-5115519393
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`58cdf53`](https://github.com/Defelo/nixpkgs-review-gha/commit/58cdf530b1149b3d878390009438cfb391f89d00))

Command: `nixpkgs-review pr 547009 -a chhoto-url.tests`
Commit: [`d04f9c727f22fa3eb764bb91d462c3815e34e9d8`](https://github.com/NixOS/nixpkgs/commit/d04f9c727f22fa3eb764bb91d462c3815e34e9d8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d04f9c727f22fa3eb764bb91d462c3815e34e9d8..pull/547009/head))
Merge: [`10706b400958a9c329c1b327a57ae3922984be83`](https://github.com/NixOS/nixpkgs/commit/10706b400958a9c329c1b327a57ae3922984be83)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/30437776505/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ygxwbm8y08vr2zxpvjfwckr8zj6ma3d6-chhoto-url-7.5.0 \
  /nix/store/ivbhblsjnpz2v3jfdjp7pykafa40h6la-vm-test-run-chhoto-url
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vb2r0n9lxmlncgw6c0bmc6pp9gy2g6ml-chhoto-url-7.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/s5rdnb636f7m9nrigvzllrglnhiwgg2x-chhoto-url-7.5.0
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- chhoto-url
- chhoto-url.tests.chhoto-url

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- chhoto-url
:grey_question: 1 package not supported on this runner:

- chhoto-url.tests.chhoto-url

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- chhoto-url
:grey_question: 1 package not supported on this runner:

- chhoto-url.tests.chhoto-url
