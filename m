From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] aegisub: 3.4.2 -> 3.5.0
Date: Wed, 07 Oct 2026 08:26:37 +0000
Message-ID: <571210.c6034039993@nixpkgs.nixlore.dev>
In-Reply-To: <571210@nixpkgs.nixlore.dev>
References: <571210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571210#issuecomment-6034039993
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 571210`
Commit: [`6546ce2975e1b5f2c05ebe71eda4cd71b3a12835`](https://github.com/NixOS/nixpkgs/commit/6546ce2975e1b5f2c05ebe71eda4cd71b3a12835) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6546ce2975e1b5f2c05ebe71eda4cd71b3a12835..pull/571210/head))
Merge: [`bfbcdb1d713864ff35e691ce337d0c653e7094f9`](https://github.com/NixOS/nixpkgs/commit/bfbcdb1d713864ff35e691ce337d0c653e7094f9)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/37592915163/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/9x91wff9yb3im9idwz092s3gwfrqp8sz-aegisub-3.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/y2fnzxgaqzmidi6176w29qwd25ysiwb6-aegisub-3.5.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- aegisub

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- aegisub
