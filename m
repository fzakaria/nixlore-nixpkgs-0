From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] direvent: Fix on Darwin
Date: Mon, 10 Aug 2026 23:20:02 +0000
Message-ID: <523471.c5247124612@nixpkgs.nixlore.dev>
In-Reply-To: <523471@nixpkgs.nixlore.dev>
References: <523471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523471#issuecomment-5247124612
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 523471`
Commit: [`9ac194437c7ca32f762526b0bbaacff2833e0ac3`](https://github.com/NixOS/nixpkgs/commit/9ac194437c7ca32f762526b0bbaacff2833e0ac3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9ac194437c7ca32f762526b0bbaacff2833e0ac3..pull/523471/head))
Merge: [`53fbd5cda652923e40d9134d362adc8f8414e730`](https://github.com/NixOS/nixpkgs/commit/53fbd5cda652923e40d9134d362adc8f8414e730)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/31441547284/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/f6lkbvx08iiz8calvq15xb3jnc14f4jz-direvent-5.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/f08klv769wqfw6rrzxh40s1miq8sw95y-direvent-5.5
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- direvent

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- direvent

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- direvent
