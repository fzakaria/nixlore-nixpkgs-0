From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parlance: init at 0-unstable-2025-11-09
Date: Wed, 05 Nov 2025 02:05:38 +0000
Message-ID: <458687.c3488814199@nixpkgs.nixlore.dev>
In-Reply-To: <458687@nixpkgs.nixlore.dev>
References: <458687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458687#issuecomment-3488814199
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458687`
Commit: [`89636e78598b69c2b39b46a9a748e7696f432cb3`](https://github.com/NixOS/nixpkgs/commit/89636e78598b69c2b39b46a9a748e7696f432cb3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/89636e78598b69c2b39b46a9a748e7696f432cb3..pull/458687/head))
Merge: [`5956852b67c1acf331bc3f22bd04d478fcfdb8a6`](https://github.com/NixOS/nixpkgs/commit/5956852b67c1acf331bc3f22bd04d478fcfdb8a6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/19088705096

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458687-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gf3n41j7mvywr1ql9q436qxikv7yvsvd-parlance-0-unstable-2025-11-03
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458687-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4lcya8pnl21n4d7rmhqpksrgilxvca4a-parlance-0-unstable-2025-11-03
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-458687-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1ci10syvfkvl643cmh4cx8njib4dgr6r-parlance-0-unstable-2025-11-03
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-458687-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gh0zd5xk2afx655sl6qfn612va699syi-parlance-0-unstable-2025-11-03
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- parlance

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- parlance

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- parlance

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- parlance
