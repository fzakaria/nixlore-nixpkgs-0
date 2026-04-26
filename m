From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] hmcl: add libxkbcommon and jdk 25, don't use system glfw by default
Date: Sun, 26 Apr 2026 05:23:38 +0000
Message-ID: <513593.c4321327365@nixpkgs.nixlore.dev>
In-Reply-To: <513593@nixpkgs.nixlore.dev>
References: <513593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513593#issuecomment-4321327365
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513593`
Commit: [`bce8fdcf53ed6222e6488290ea5969347dd94a6c`](https://github.com/NixOS/nixpkgs/commit/bce8fdcf53ed6222e6488290ea5969347dd94a6c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bce8fdcf53ed6222e6488290ea5969347dd94a6c..pull/513593/head))
Merge: [`9a98f4f25e55d4e798ff8b93ee489527520f3811`](https://github.com/NixOS/nixpkgs/commit/9a98f4f25e55d4e798ff8b93ee489527520f3811)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/24948989616

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513593-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/g54llnlin8nazfllx2ghk03skr7mz514-hmcl-3.12.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513593-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/qa6131wijcxayz8hd7rk7ps1rb7cahyv-hmcl-3.12.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513593-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/m01hgspjwpni36xlyh2q6c7z60lzy417-hmcl-3.12.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513593-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/xa1adkp5ighilfcadkvlcy8dxb9s9qn6-hmcl-3.12.4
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
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hmcl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hmcl
