From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] chipass: 2026.09.0 -> 2026.11.2
Date: Thu, 03 Dec 2026 18:32:10 +0000
Message-ID: <597139.c7388290822@nixpkgs.nixlore.dev>
In-Reply-To: <597139@nixpkgs.nixlore.dev>
References: <597139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597139#issuecomment-7388290822
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8acb5d7`](https://github.com/Defelo/nixpkgs-review-gha/commit/8acb5d7333171c56870e27ef5bbd1323c5b8b396))

Command: `nixpkgs-review pr 597139 --tests`
Commit: [`9da79a5c9b4c12603821e09dc9c9ddb6fa6d61a3`](https://github.com/NixOS/nixpkgs/commit/9da79a5c9b4c12603821e09dc9c9ddb6fa6d61a3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9da79a5c9b4c12603821e09dc9c9ddb6fa6d61a3..pull/597139/head))
Merge: [`79b658dc3b3c9e3d90116f9d9c6a5d51af55ec26`](https://github.com/NixOS/nixpkgs/commit/79b658dc3b3c9e3d90116f9d9c6a5d51af55ec26)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/47170043788/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1a3rqsmb45rbn56mdmsdmy7dmh8jbdkz-vm-test-run-chipass \
  /nix/store/8aw8hs8lilr4i7xh10arpf293mabigkl-chipass-2026.11.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jdxlcfkbsinfk0jpnzzrz7wzdzv2dyd4-chipass-2026.11.2
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- chipass.tests.chipass
:white_check_mark: 1 package built:

- chipass

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- chipass
:grey_question: 1 package not supported on this runner:

- chipass.tests.chipass
