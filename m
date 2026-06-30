From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glitchtip: 6.1.8 -> 6.2.0
Date: Tue, 30 Jun 2026 23:16:29 +0000
Message-ID: <537198.c4848686002@nixpkgs.nixlore.dev>
In-Reply-To: <537198@nixpkgs.nixlore.dev>
References: <537198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537198#issuecomment-4848686002
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`963e273`](https://github.com/Defelo/nixpkgs-review-gha/commit/963e273247efe51d5d93875f68fc9a3ec8640666))

Command: `nixpkgs-review pr 537198 -a glitchtip.tests`
Commit: [`4a121cc25a66c3b9c11bd830f71be98367404829`](https://github.com/NixOS/nixpkgs/commit/4a121cc25a66c3b9c11bd830f71be98367404829) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4a121cc25a66c3b9c11bd830f71be98367404829..pull/537198/head))
Merge: [`80ac2e53222b138790529b70dccf162b347565dd`](https://github.com/NixOS/nixpkgs/commit/80ac2e53222b138790529b70dccf162b347565dd)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/28481699461/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/i3vkgnib2vc22m4r1kdg1vymh882bbfv-glitchtip-6.2.0 \
  /nix/store/ygp8icmn8a06fzknsab1cg1b87lnra5z-vm-test-run-glitchtip
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/isbdr9bbvpwfcqriv9f2p4ds4mjdk0pd-glitchtip-6.2.0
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
