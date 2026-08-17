From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ultrastardx: on darwin
Date: Mon, 17 Aug 2026 23:52:25 +0000
Message-ID: <521960.c5321627022@nixpkgs.nixlore.dev>
In-Reply-To: <521960@nixpkgs.nixlore.dev>
References: <521960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521960#issuecomment-5321627022
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 521960`
Commit: [`73164ed021c5ff29a5e7d60171fd2f92a6b55ffa`](https://github.com/NixOS/nixpkgs/commit/73164ed021c5ff29a5e7d60171fd2f92a6b55ffa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/73164ed021c5ff29a5e7d60171fd2f92a6b55ffa..pull/521960/head))
Merge: [`baa2ffa73082fdcb733513436008454081d42314`](https://github.com/NixOS/nixpkgs/commit/baa2ffa73082fdcb733513436008454081d42314)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/32081825558/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/3a8xw83d0wdf58ccwhxjcsj71lmw7lka-ultrastardx-2026.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/n032l3j3vbf7lv6n2bwqihxvv22dr2ai-ultrastardx-2026.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/95afma97s36xwmazypyhyg1vq6gzvgy7-ultrastardx-2026.8.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- ultrastardx

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- ultrastardx

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- ultrastardx
