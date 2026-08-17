From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go2tv: 2.1.0 -> 2.5.0
Date: Mon, 17 Aug 2026 11:37:48 +0000
Message-ID: <553622.c5315524197@nixpkgs.nixlore.dev>
In-Reply-To: <553622@nixpkgs.nixlore.dev>
References: <553622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553622#issuecomment-5315524197
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 553622`
Commit: [`52b383b6c3ce2e8208c400e73e307451f3ded584`](https://github.com/NixOS/nixpkgs/commit/52b383b6c3ce2e8208c400e73e307451f3ded584) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/52b383b6c3ce2e8208c400e73e307451f3ded584..pull/553622/head))
Merge: [`42efb30a3e5a56192052f9cb0c45f2c6f222e2c0`](https://github.com/NixOS/nixpkgs/commit/42efb30a3e5a56192052f9cb0c45f2c6f222e2c0)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/32025375819/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/agw8iqv4ymqxsa6xvnljna7l3dpsmj2q-go2tv-2.5.0 \
  /nix/store/sngpr4nd3v6wxy1jcwzlyrrap195h8n5-go2tv-lite-2.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/8s5m5g0y30k924vffs6vw2lqh1fgjgy6-go2tv-lite-2.5.0 \
  /nix/store/lw96l1xi1krm4p85qvqp6bm37jbw2c3z-go2tv-2.5.0
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- go2tv
- go2tv-lite

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- go2tv
- go2tv-lite
