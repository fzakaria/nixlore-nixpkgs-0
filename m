From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: 0.2.0-nightly-2026-04-23 -> 0.5.0
Date: Sun, 16 Aug 2026 21:11:12 +0000
Message-ID: <543755.c5309691272@nixpkgs.nixlore.dev>
In-Reply-To: <543755@nixpkgs.nixlore.dev>
References: <543755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543755#issuecomment-5309691272
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 543755`
Commit: [`d49309590fea516e7a249b28942aefe9b45f436a`](https://github.com/NixOS/nixpkgs/commit/d49309590fea516e7a249b28942aefe9b45f436a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d49309590fea516e7a249b28942aefe9b45f436a..pull/543755/head))
Merge: [`dccec09a944b7e3891c7c9970a7912917f6f6366`](https://github.com/NixOS/nixpkgs/commit/dccec09a944b7e3891c7c9970a7912917f6f6366)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/31971724182/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/rclmib8bgwv1ih5yxxs83rnxdba8rlrb-ruffle-0.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/b1k17d7i4pvxhcyjv92pk20f224sx3b6-ruffle-0.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/ygm98ih5bhws2iq1v6r1p4rvkg9bk4gm-ruffle-0.5.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- ruffle

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- ruffle

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- ruffle
