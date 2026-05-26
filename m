From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] alliance: unbreak
Date: Tue, 26 May 2026 05:10:06 +0000
Message-ID: <524228.c4540310789@nixpkgs.nixlore.dev>
In-Reply-To: <524228@nixpkgs.nixlore.dev>
References: <524228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524228#issuecomment-4540310789
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 524228`
Commit: [`ca57ca7d33fb283ed85e52cc83b52620ce9ad012`](https://github.com/NixOS/nixpkgs/commit/ca57ca7d33fb283ed85e52cc83b52620ce9ad012) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ca57ca7d33fb283ed85e52cc83b52620ce9ad012..pull/524228/head))
Merge: [`7909259dd60809e0b218dd603256bd1b78a04c39`](https://github.com/NixOS/nixpkgs/commit/7909259dd60809e0b218dd603256bd1b78a04c39)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26433335212

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-524228-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/rzmaz1hxy1cxpm83lhqz4bwzy74ji6bp-alliance-5.1.1-unstable-2025-02-24
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-524228-aarch64-linux \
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
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
