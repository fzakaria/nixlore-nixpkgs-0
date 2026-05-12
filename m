From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alt-tab-macos: build from source
Date: Tue, 12 May 2026 04:28:23 +0000
Message-ID: <505715.c4427335606@nixpkgs.nixlore.dev>
In-Reply-To: <505715@nixpkgs.nixlore.dev>
References: <505715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505715#issuecomment-4427335606
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 505715`
Commit: [`3931241e764d87c77b1727f06892f39ab9aa408f`](https://github.com/NixOS/nixpkgs/commit/3931241e764d87c77b1727f06892f39ab9aa408f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3931241e764d87c77b1727f06892f39ab9aa408f..pull/505715/head))
Merge: [`a0abb0149f1555ee8a4f96b186566e501ce852b8`](https://github.com/NixOS/nixpkgs/commit/a0abb0149f1555ee8a4f96b186566e501ce852b8)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25713048689

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-505715-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/91d9c7n27scd40w1rmmwhqw6cyhic0i0-alt-tab-macos-10.12.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-505715-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/0sx0gws84h7zxkg1fkkbakipdg1zbb3h-alt-tab-macos-10.12.0
```
---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- alt-tab-macos

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- alt-tab-macos
