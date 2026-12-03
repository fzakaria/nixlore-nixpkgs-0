From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] chipass: 2026.09.0 -> 2026.11.2
Date: Thu, 03 Dec 2026 18:33:48 +0000
Message-ID: <597138.c7388331957@nixpkgs.nixlore.dev>
In-Reply-To: <597138@nixpkgs.nixlore.dev>
References: <597138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597138#issuecomment-7388331957
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8acb5d7`](https://github.com/Defelo/nixpkgs-review-gha/commit/8acb5d7333171c56870e27ef5bbd1323c5b8b396))

Command: `nixpkgs-review pr 597138 --tests`
Commit: [`d621ceb8a5fc3981582976f99f1043355989a7f1`](https://github.com/NixOS/nixpkgs/commit/d621ceb8a5fc3981582976f99f1043355989a7f1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d621ceb8a5fc3981582976f99f1043355989a7f1..pull/597138/head))
Merge: [`8ec0f15a3ffad20fb1f4348a681bb0145ffd979e`](https://github.com/NixOS/nixpkgs/commit/8ec0f15a3ffad20fb1f4348a681bb0145ffd979e)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/47170183736/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sqqmzr9985pw90r901pyhh0ddvqn18vr-vm-test-run-chipass \
  /nix/store/7cdjh59g39dxwf7p698qfsq9zlgzcjf6-chipass-2026.11.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/98j3mj3p4rcj89bhfigdig22xnsm9ami-chipass-2026.11.2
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
