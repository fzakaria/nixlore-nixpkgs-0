From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alliance: unbreak
Date: Mon, 25 May 2026 12:43:24 +0000
Message-ID: <523992.c4534341757@nixpkgs.nixlore.dev>
In-Reply-To: <523992@nixpkgs.nixlore.dev>
References: <523992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523992#issuecomment-4534341757
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523992`
Commit: [`a2e94ff957e4317cf3190e2ba312bbee28199047`](https://github.com/NixOS/nixpkgs/commit/a2e94ff957e4317cf3190e2ba312bbee28199047) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a2e94ff957e4317cf3190e2ba312bbee28199047..pull/523992/head))
Merge: [`baed4e29ad2a1397592233c3e349742fe8aab769`](https://github.com/NixOS/nixpkgs/commit/baed4e29ad2a1397592233c3e349742fe8aab769)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26400714959

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523992-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/rzmaz1hxy1cxpm83lhqz4bwzy74ji6bp-alliance-5.1.1-unstable-2025-02-24
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523992-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/4a0pch72yjx2q83yfwrd577srqgbi9ag-alliance-5.1.1-unstable-2025-02-24
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- alliance

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- alliance

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
