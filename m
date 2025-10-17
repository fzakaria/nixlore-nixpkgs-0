From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bruijn: 0-unstable-2025-09-28 -> 0-unstable-2025-10-09
Date: Fri, 17 Oct 2025 10:14:50 +0000
Message-ID: <452879.c3414804291@nixpkgs.nixlore.dev>
In-Reply-To: <452879@nixpkgs.nixlore.dev>
References: <452879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452879#issuecomment-3414804291
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452879`
Commit: [`6bf21927f90a8a5d6a1abde5d5c020d96bb7480a`](https://github.com/NixOS/nixpkgs/commit/6bf21927f90a8a5d6a1abde5d5c020d96bb7480a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6bf21927f90a8a5d6a1abde5d5c020d96bb7480a..pull/452879/head))
Merge: [`dc1dfa25136d764fde6b25a5c861ed64a838273a`](https://github.com/NixOS/nixpkgs/commit/dc1dfa25136d764fde6b25a5c861ed64a838273a)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18589394362

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452879-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/w9dm1kp3apw0xxzscbll8ca7ggygx0bj-bruijn-0-unstable-2025-10-09 \
  /nix/store/2r6rs1r6ix5paidpi38r0g09ikm7bsxv-bruijn-0-unstable-2025-10-09-data \
  /nix/store/d3p0rb8ngrx83mybrgqqhzb15sgcbdkk-pkgs-lib-formats-tests
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452879-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5fyhxvmzqjjx3wqgzwj1qwx84nq6yfbd-bruijn-0-unstable-2025-10-09 \
  /nix/store/hz83jh4pghkk3z5sxha9kr4bs7553szj-bruijn-0-unstable-2025-10-09-data \
  /nix/store/x1axk4fy72ip2nrdqbbcwir1sa3wnij6-pkgs-lib-formats-tests
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-452879-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/59ks06sqa85jaz1babdrm1x7lgd9lij1-bruijn-0-unstable-2025-10-09 \
  /nix/store/l8vyc4513a509z8iqvqf6na0bj61qnmy-bruijn-0-unstable-2025-10-09-data \
  /nix/store/q9j0yaiams0zi505b2n9jcd3xisimpx7-pkgs-lib-formats-tests
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-452879-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/326x2qvjbw307jh5xy9rxdpp80x9dm8c-bruijn-0-unstable-2025-10-09 \
  /nix/store/alq82p7n0pwcl9h40syqym37lidama3b-bruijn-0-unstable-2025-10-09-data \
  /nix/store/7nl59m9mss9llsmcfw60xd379qyqgq7i-pkgs-lib-formats-tests
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- bruijn
- bruijn.data
- tests.pkgs-lib

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- bruijn
- bruijn.data
- tests.pkgs-lib

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- bruijn
- bruijn.data
- tests.pkgs-lib

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- bruijn
- bruijn.data
- tests.pkgs-lib
