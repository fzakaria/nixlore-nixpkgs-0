From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m32-edit: 4.4 -> 4.4.1, x32-edit: 4.4 -> 4.4.1
Date: Tue, 09 Dec 2025 21:49:24 +0000
Message-ID: <462742.c3634428274@nixpkgs.nixlore.dev>
In-Reply-To: <462742@nixpkgs.nixlore.dev>
References: <462742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462742#issuecomment-3634428274
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 462742`
Commit: [`97fa48f70280d61a413c21e54a23d2e0c31ba630`](https://github.com/NixOS/nixpkgs/commit/97fa48f70280d61a413c21e54a23d2e0c31ba630) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/97fa48f70280d61a413c21e54a23d2e0c31ba630..pull/462742/head))
Merge: [`37221eb9438d2e5c1f91abd5c14ae4f528254dc6`](https://github.com/NixOS/nixpkgs/commit/37221eb9438d2e5c1f91abd5c14ae4f528254dc6)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/20078846415

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-462742-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/3kjj5k2cxkbv98w7pa8sk2id9vcg2c3l-m32-edit-4.4.1 \
  /nix/store/7fl1j79glk40w2wxv8qnd7dm237m26n3-x32-edit-4.4.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-462742-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/wa1kpj1igiii07r81ylf3kfn3631m7fc-m32-edit-4.4.1 \
  /nix/store/p0f4g5f7ikcnk8wkzl2gvq2sb3j0v6f3-x32-edit-4.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- m32edit
- x32edit

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- m32edit
- x32edit

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
