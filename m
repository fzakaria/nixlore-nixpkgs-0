From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-arch-lint: 1.17.0 -> 1.18.0
Date: Sat, 22 Aug 2026 23:56:16 +0000
Message-ID: <555206.c5383245413@nixpkgs.nixlore.dev>
In-Reply-To: <555206@nixpkgs.nixlore.dev>
References: <555206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555206#issuecomment-5383245413
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 555206`
Commit: [`75bf61c7c8634804ca9aae70102bb83214b305a8`](https://github.com/NixOS/nixpkgs/commit/75bf61c7c8634804ca9aae70102bb83214b305a8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/75bf61c7c8634804ca9aae70102bb83214b305a8..pull/555206/head))
Merge: [`7fae0cd9fd794f65824d6bc7008f79c9964c8df5`](https://github.com/NixOS/nixpkgs/commit/7fae0cd9fd794f65824d6bc7008f79c9964c8df5)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/32606286776/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/ag68khcbfnf2d64wkrdhbs7rwlxr94cy-go-arch-lint-1.18.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/grhc6asrnwm30rr861a4f7x2a5psxpr1-go-arch-lint-1.18.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/fpx2p4hw3zql8fjs5lnhkimh08ppyqkh-go-arch-lint-1.18.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- go-arch-lint

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- go-arch-lint

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- go-arch-lint
