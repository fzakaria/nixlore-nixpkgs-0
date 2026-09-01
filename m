From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freedv: 2.3.1 -> 2.4.0
Date: Tue, 01 Sep 2026 08:42:22 +0000
Message-ID: <556862.c5491340835@nixpkgs.nixlore.dev>
In-Reply-To: <556862@nixpkgs.nixlore.dev>
References: <556862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556862#issuecomment-5491340835
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 556862`
Commit: [`0f26f8f3b050ede6975e378d6d7fe19833bcc7e8`](https://github.com/NixOS/nixpkgs/commit/0f26f8f3b050ede6975e378d6d7fe19833bcc7e8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0f26f8f3b050ede6975e378d6d7fe19833bcc7e8..pull/556862/head))
Merge: [`fc11e80eeeae4f89b56efd0e369a54abeeca54d5`](https://github.com/NixOS/nixpkgs/commit/fc11e80eeeae4f89b56efd0e369a54abeeca54d5)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/33487725599/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/jf3z4n832ygfvjjazc09zdx35xaswvb0-freedv-2.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/dxhgdvyr85zgf42lf51mgxmv3kbwghrh-freedv-2.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/ga2wjkzg8idqy79v8rsqv8jigzpha96k-freedv-2.4.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- freedv

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- freedv

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- freedv
