From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aegisub: 3.4.2 -> 3.5.0
Date: Wed, 07 Oct 2026 07:09:49 +0000
Message-ID: <571135.c6032874869@nixpkgs.nixlore.dev>
In-Reply-To: <571135@nixpkgs.nixlore.dev>
References: <571135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571135#issuecomment-6032874869
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 571135`
Commit: [`0de44a98cfaafc69fb869b93d66912a3472d1a00`](https://github.com/NixOS/nixpkgs/commit/0de44a98cfaafc69fb869b93d66912a3472d1a00) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0de44a98cfaafc69fb869b93d66912a3472d1a00..pull/571135/head))
Merge: [`81f961960f7a1dbdd4b21b6f50d46410b3be6ea7`](https://github.com/NixOS/nixpkgs/commit/81f961960f7a1dbdd4b21b6f50d46410b3be6ea7)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/37584810866/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/50sz44x0vnrwvlcxx18lj8prbq7k4iq7-aegisub-3.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/qrfibwdnzcpsfx4xilmcbpk22dxjsxgw-aegisub-3.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/8phgwzjdccabzyayp02z255ifdpj2rlf-aegisub-3.5.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- aegisub

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- aegisub

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- aegisub
