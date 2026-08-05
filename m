From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zipline: 4.6.4 -> 4.6.5
Date: Wed, 05 Aug 2026 18:30:26 +0000
Message-ID: <549617.c5195716002@nixpkgs.nixlore.dev>
In-Reply-To: <549617@nixpkgs.nixlore.dev>
References: <549617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549617#issuecomment-5195716002
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dbaa56f`](https://github.com/Defelo/nixpkgs-review-gha/commit/dbaa56fa0dbcda75a707627de7585c08e329f9c9))

Command: `nixpkgs-review pr 549617 -a zipline.tests`
Commit: [`e0c22449df92f8ea66b56ebeadb8515b55170449`](https://github.com/NixOS/nixpkgs/commit/e0c22449df92f8ea66b56ebeadb8515b55170449) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e0c22449df92f8ea66b56ebeadb8515b55170449..pull/549617/head))
Merge: [`06c3fb71290426c24fb10acd2f8ce24b9ec24cc2`](https://github.com/NixOS/nixpkgs/commit/06c3fb71290426c24fb10acd2f8ce24b9ec24cc2)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/31034033296/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jar0qpnkqqkdc9zc574v8rj56n8jq5b6-zipline-4.6.5 \
  /nix/store/wmixadg5d6053lr0z2n6k9v5fpjb0fmy-vm-test-run-zipline
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/cw9dpyvwxqzx6ivji8w13mz0nmvsc445-zipline-4.6.5
```
---
### `x86_64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 2 packages built:

- zipline
- zipline.tests.zipline

---
### `aarch64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 1 package built:

- zipline
:grey_question: 1 package not supported on this runner:

- zipline.tests.zipline

---
### `aarch64-darwin` (sandbox = relaxed)
:grey_question: 1 package not supported on this runner:

- zipline.tests.zipline
