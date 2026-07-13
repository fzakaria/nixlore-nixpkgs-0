From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmcl: 3.15.2 -> 3.15.3
Date: Mon, 13 Jul 2026 11:35:09 +0000
Message-ID: <541303.c4957505770@nixpkgs.nixlore.dev>
In-Reply-To: <541303@nixpkgs.nixlore.dev>
References: <541303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541303#issuecomment-4957505770
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 541303`
Commit: [`684605e11c8d13f6f7087bf1b3c98bb2d66bd97b`](https://github.com/NixOS/nixpkgs/commit/684605e11c8d13f6f7087bf1b3c98bb2d66bd97b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/684605e11c8d13f6f7087bf1b3c98bb2d66bd97b..pull/541303/head))
Merge: [`e3a27e1d53550baabda9afbd842c84f69f285560`](https://github.com/NixOS/nixpkgs/commit/e3a27e1d53550baabda9afbd842c84f69f285560)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/29246497368/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/1p0lllbmcknlhbwiv0nvh13xas0whr98-hmcl-3.15.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/9gkhrgqi5q55np28n85xmdm2ifw5dqrh-hmcl-3.15.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/7ld6a5bh5rvmgqzwqg48m8w2apg230hf-hmcl-3.15.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hmcl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hmcl

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- hmcl
