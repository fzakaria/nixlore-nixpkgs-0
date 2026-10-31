From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monit: 5.35.2 -> 6.0.0
Date: Sat, 31 Oct 2026 01:21:52 +0000
Message-ID: <532144.c6537100785@nixpkgs.nixlore.dev>
In-Reply-To: <532144@nixpkgs.nixlore.dev>
References: <532144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532144#issuecomment-6537100785
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 532144 --eval local`
Commit: [`23e9e209ee425f90835325555bee864f25b84c7d`](https://github.com/NixOS/nixpkgs/commit/23e9e209ee425f90835325555bee864f25b84c7d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/23e9e209ee425f90835325555bee864f25b84c7d..pull/532144/head))
Merge: [`20a533feef57f9e7390eb3d52aeeee71fa1bb588`](https://github.com/NixOS/nixpkgs/commit/20a533feef57f9e7390eb3d52aeeee71fa1bb588)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41149817497/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vfzswfgq8azrgmxhqirvb3lb82yacs24-monit-6.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2gjza86x9zrww9dvys5jkxa1r4bz3m6r-monit-6.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dd5cndyqfj7aj3ybbjvy64dvh32wyrln-monit-6.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- monit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- monit

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- monit
