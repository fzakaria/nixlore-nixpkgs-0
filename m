From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glitchtip: 6.1.6 -> 6.1.8
Date: Fri, 12 Jun 2026 10:47:23 +0000
Message-ID: <530921.c4690414797@nixpkgs.nixlore.dev>
In-Reply-To: <530921@nixpkgs.nixlore.dev>
References: <530921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530921#issuecomment-4690414797
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`feda3ef`](https://github.com/Defelo/nixpkgs-review-gha/commit/feda3ef36fd99c4a0055d697fb32bb0565b852cd))

Command: `nixpkgs-review pr 530921 -a glitchtip.tests`
Commit: [`bda71c4b7130dee4b3b6e1bf2f99b80099762113`](https://github.com/NixOS/nixpkgs/commit/bda71c4b7130dee4b3b6e1bf2f99b80099762113) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bda71c4b7130dee4b3b6e1bf2f99b80099762113..pull/530921/head))
Merge: [`2be649ae6c1a2e5398bf3e7f97b47c68d508fe55`](https://github.com/NixOS/nixpkgs/commit/2be649ae6c1a2e5398bf3e7f97b47c68d508fe55)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/27410633823/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ywx0xs907911ss1l43bvlxcf97lsi7ak-glitchtip-6.1.8 \
  /nix/store/ifn2fdrcvk9l8a8dkz0amh25nlkw60am-vm-test-run-glitchtip
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/m278kkhiicfj3hz0zibn0rvy5glhj6js-glitchtip-6.1.8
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
