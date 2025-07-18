From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [25.05] nixos/chhoto-url: init module
Date: Fri, 18 Jul 2025 13:34:49 +0000
Message-ID: <426376.c3089505113@nixpkgs.nixlore.dev>
In-Reply-To: <426376@nixpkgs.nixlore.dev>
References: <426376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426376#issuecomment-3089505113
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 426376`
Commit: [`a2aec13e69eca9adfe6e0b74a2538cb445d6d44b`](https://github.com/NixOS/nixpkgs/commit/a2aec13e69eca9adfe6e0b74a2538cb445d6d44b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a2aec13e69eca9adfe6e0b74a2538cb445d6d44b..pull/426376/head))
Merge: [`ad15acab79dd6e280b079084f6fdea75a794035e`](https://github.com/NixOS/nixpkgs/commit/ad15acab79dd6e280b079084f6fdea75a794035e)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16371664686

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-426376-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/873cc2l6h97n3f3gljvl1a0dhknd29l5-chhoto-url-6.2.8
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-426376-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5mpw6ji3dj4fflq7cfb3amnsd8hhnlbq-chhoto-url-6.2.8
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-426376-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nfsfbmmcxn9pgavxrfnqr96lpf56k2h7-chhoto-url-6.2.8
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- chhoto-url

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 package built:

- chhoto-url

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chhoto-url

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chhoto-url
