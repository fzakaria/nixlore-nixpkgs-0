From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msolve: 0.9.5 -> 0.10.0
Date: Mon, 15 Jun 2026 17:29:44 +0000
Message-ID: <531976.c4710543464@nixpkgs.nixlore.dev>
In-Reply-To: <531976@nixpkgs.nixlore.dev>
References: <531976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531976#issuecomment-4710543464
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`ff36915`](https://github.com/Defelo/nixpkgs-review-gha/commit/ff36915f1e28da0b665acd3c3c5cc93c6bcb12c1))

Command: `nixpkgs-review pr 531976`
Commit: [`637abc14d3f6e4700c2c138ba35c2b23a9c52c92`](https://github.com/NixOS/nixpkgs/commit/637abc14d3f6e4700c2c138ba35c2b23a9c52c92) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/637abc14d3f6e4700c2c138ba35c2b23a9c52c92..pull/531976/head))
Merge: [`b97402dbf1e7ea531a46c10c20e0848ad38a94f2`](https://github.com/NixOS/nixpkgs/commit/b97402dbf1e7ea531a46c10c20e0848ad38a94f2)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/27563502781/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/k64s11kqarlhhwiwv1qj1gdx0zf9k792-macaulay2-1.26.06 \
  /nix/store/f14v54j3j06sx35jhi7mmwszj4xi5hc8-msolve-0.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/bl61m3gmw0aknind1xqvkr4kj4mpzavx-msolve-0.10.0 \
  /nix/store/cg9vpiirxmhzhbs5s1s31xj8lfr8n3iz-macaulay2-1.26.06
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/4pr86qhkkycrb088hc81bwg6hl9y0dsj-macaulay2-1.26.06 \
  /nix/store/dw300rsgywa103kj82c0abf66n549n9r-msolve-0.10.0
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- macaulay2
- msolve

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- macaulay2
- msolve

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- macaulay2
- msolve
