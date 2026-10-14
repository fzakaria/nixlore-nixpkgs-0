From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wxsqlite3: 4.11.2 -> 4.12.8
Date: Wed, 14 Oct 2026 12:50:59 +0000
Message-ID: <498907.c6168750745@nixpkgs.nixlore.dev>
In-Reply-To: <498907@nixpkgs.nixlore.dev>
References: <498907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498907#issuecomment-6168750745
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`af6a071`](https://github.com/Defelo/nixpkgs-review-gha/commit/af6a071a7258d67caa963aefd0b41aa6d9a38f9c))

Command: `nixpkgs-review pr 498907`
Commit: [`f4753af2f6f1599db0293194694c04a1dd4070d4`](https://github.com/NixOS/nixpkgs/commit/f4753af2f6f1599db0293194694c04a1dd4070d4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f4753af2f6f1599db0293194694c04a1dd4070d4..pull/498907/head))
Merge: [`8daeaf5c38eed29e0a3b15fce0bf02905a5f0681`](https://github.com/NixOS/nixpkgs/commit/8daeaf5c38eed29e0a3b15fce0bf02905a5f0681)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/38564882419/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/wpw0b8vdlnr3b0gpralc42x5wq3y61my-lenmus-6.0.1-unstable-2025-09-15 \
  /nix/store/p9j771x9q1gcmyf3v1kggawjag5lz24s-wxsqlite3-4.12.8 \
  /nix/store/rzf4wzwcj835j9hb3zh7nhvs2v9r7nqb-wxsqliteplus-0.4.0 \
  /nix/store/9k5i1vcdgpdffljl3w0ahssv512x1i1w-money-manager-ex-1.9.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/fs875fkfafzb07a591ckf69di75y51ik-wxsqlite3-4.12.8 \
  /nix/store/r0q22mlckxqa6bk9gmqqv8mn2qmzakwp-money-manager-ex-1.9.2 \
  /nix/store/rr6s6nm46mmff08qzng60agxsm8qbp2h-lenmus-6.0.1-unstable-2025-09-15 \
  /nix/store/j7jj4kbvba6wm66y9gk482nzmnj7sq23-wxsqliteplus-0.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/d41phmqb38dxkzflv68zdfkv2w748bis-wxsqliteplus-0.4.0 \
  /nix/store/a7f29n0n9q0d40yjwmwjp8hsjc8wg68k-lenmus-6.0.1-unstable-2025-09-15 \
  /nix/store/kj3z1grkmsqcnr3rzjd1g6cxj63qk79z-wxsqlite3-4.12.8 \
  /nix/store/7dalq5alp7qkiv7m99afnsx440i7c4y5-money-manager-ex-1.9.2
```
---
### `x86_64-linux`
:white_check_mark: 4 packages built:

- wxsqlite3
- wxsqliteplus
- mmex
- lenmus

---
### `aarch64-linux`
:white_check_mark: 4 packages built:

- wxsqlite3
- wxsqliteplus
- lenmus
- mmex

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 4 packages built:

- lenmus
- mmex
- wxsqlite3
- wxsqliteplus
