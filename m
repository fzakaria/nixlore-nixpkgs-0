From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-findutils: fix build
Date: Wed, 31 Dec 2025 16:25:20 +0000
Message-ID: <475651.c3702469850@nixpkgs.nixlore.dev>
In-Reply-To: <475651@nixpkgs.nixlore.dev>
References: <475651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475651#issuecomment-3702469850
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475651`
Commit: [`bae637d240342be317cd50be228db45a296b2964`](https://github.com/NixOS/nixpkgs/commit/bae637d240342be317cd50be228db45a296b2964) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bae637d240342be317cd50be228db45a296b2964..pull/475651/head))
Merge: [`9ca6eeabba9938e36780b48122031e2f7b8c8c93`](https://github.com/NixOS/nixpkgs/commit/9ca6eeabba9938e36780b48122031e2f7b8c8c93)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20622837015

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475651-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jd673ahkd0bdjk9mxpcq83m447kdsrgy-uutils-findutils-0.8.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475651-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yi22k9hb85f112c4zbv9ckkxm4fj65s5-uutils-findutils-0.8.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475651-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/h61y19mayxwwdq9a31crxk18kdicnpp7-uutils-findutils-0.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- uutils-findutils

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- uutils-findutils

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- uutils-findutils
