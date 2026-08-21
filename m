From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redis: 8.8.1 -> 8.10.1
Date: Fri, 21 Aug 2026 18:58:49 +0000
Message-ID: <549488.c5374037410@nixpkgs.nixlore.dev>
In-Reply-To: <549488@nixpkgs.nixlore.dev>
References: <549488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549488#issuecomment-5374037410
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 549488`
Commit: [`feade799ffbb9f99f946f694a1943ebc6a01fd14`](https://github.com/NixOS/nixpkgs/commit/feade799ffbb9f99f946f694a1943ebc6a01fd14) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/feade799ffbb9f99f946f694a1943ebc6a01fd14..pull/549488/head))
Merge: [`a8565732df864e0190c38e3f6f604ff5d6350996`](https://github.com/NixOS/nixpkgs/commit/a8565732df864e0190c38e3f6f604ff5d6350996)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/32515195314/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/flc484891pf5169ymq3af1710mhdzzbv-redis-8.10.1 \
  /nix/store/5n320aicq6yg8fmb4lpp6r53si5xva4l-discourse-2026.7.1 \
  /nix/store/cw0k4syf3rbxfa7lnvvqh7mqwfykbxcq-discourse-2026.7.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/iagrnr55d3jd2wglk87269fz2d1q6bkv-discourse-2026.7.1 \
  /nix/store/xq99kb7wbykfblkgbwwhiv81vi9wpgyq-redis-8.10.1 \
  /nix/store/xkxzxj5cqhn8s9sjlzb3g8b5afak9j6b-discourse-2026.7.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/py7k7j7y37jqgfb7awbhq06wkyhj8bx3-redis-8.10.1
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- discourse
- discourseAllPlugins
- redis

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- discourse
- discourseAllPlugins
- redis

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- redis
