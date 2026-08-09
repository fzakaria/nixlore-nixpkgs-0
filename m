From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gloox: fixed darwin
Date: Sun, 09 Aug 2026 14:05:50 +0000
Message-ID: <520703.c5231924447@nixpkgs.nixlore.dev>
In-Reply-To: <520703@nixpkgs.nixlore.dev>
References: <520703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520703#issuecomment-5231924447
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 520703`
Commit: [`63f0c9d3e87003e05b9a2155796c9b0beab55233`](https://github.com/NixOS/nixpkgs/commit/63f0c9d3e87003e05b9a2155796c9b0beab55233) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/63f0c9d3e87003e05b9a2155796c9b0beab55233..pull/520703/head))
Merge: [`05a2414552e9cbf0dccd178e1da4daf1582901db`](https://github.com/NixOS/nixpkgs/commit/05a2414552e9cbf0dccd178e1da4daf1582901db)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/31317159994/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/xqxqn0kh550xw75gcdsqjp6xwqx35157-gloox-1.0.28
```
---
### `x86_64-linux`
:x: 2 packages failed to build:

- gloox
- zeroad-unwrapped

---
### `aarch64-linux`
:x: 2 packages failed to build:

- gloox
- zeroad-unwrapped

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- gloox
