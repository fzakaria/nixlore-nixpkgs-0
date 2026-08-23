From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] zipline: 4.6.5 -> 4.7.0
Date: Sun, 23 Aug 2026 18:39:46 +0000
Message-ID: <555778.c5387785585@nixpkgs.nixlore.dev>
In-Reply-To: <555778@nixpkgs.nixlore.dev>
References: <555778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555778#issuecomment-5387785585
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bd2d06d`](https://github.com/Defelo/nixpkgs-review-gha/commit/bd2d06d78f6a1790856113f9a3b93cb76e39dc76))

Command: `nixpkgs-review pr 555778 -a zipline.tests`
Commit: [`78525d88ede17a72a11ad13d364e158122ac7a48`](https://github.com/NixOS/nixpkgs/commit/78525d88ede17a72a11ad13d364e158122ac7a48) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/78525d88ede17a72a11ad13d364e158122ac7a48..pull/555778/head))
Merge: [`c7f8a22ed884668cb2925a4c22f29f13f95312ca`](https://github.com/NixOS/nixpkgs/commit/c7f8a22ed884668cb2925a4c22f29f13f95312ca)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/32658370339/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0qc5wkpg74iyixm7zfw4l87s34hkgdp4-vm-test-run-zipline \
  /nix/store/3v9yxyg43lbfw20xm332q92b61phi7x3-zipline-4.7.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fc58wy73m9v6y86wnk9vr124jw9qwy3c-zipline-4.7.0
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- zipline
- zipline.tests.zipline

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- zipline
:grey_question: 1 package not supported on this runner:

- zipline.tests.zipline
