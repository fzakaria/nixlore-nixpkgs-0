From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kvrocks: init at 2.15.0
Date: Mon, 20 Apr 2026 07:25:06 +0000
Message-ID: <511656.c4278630280@nixpkgs.nixlore.dev>
In-Reply-To: <511656@nixpkgs.nixlore.dev>
References: <511656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511656#issuecomment-4278630280
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511656`
Commit: [`1acd19f45d47b615ebf362467392a004bbf186c4`](https://github.com/NixOS/nixpkgs/commit/1acd19f45d47b615ebf362467392a004bbf186c4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1acd19f45d47b615ebf362467392a004bbf186c4..pull/511656/head))
Merge: [`d5e07e8897f234d0b8b638e27946dc134ba3c989`](https://github.com/NixOS/nixpkgs/commit/d5e07e8897f234d0b8b638e27946dc134ba3c989)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/24652037783

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511656-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/x0iqc0sqkkf6g3kgw5hyhykxpmzzmpp9-hat-trie-0.7.1 \
  /nix/store/15j3rw6x5a0imz2a4g668z32w7219vmy-kvrocks-2.15.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511656-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/0nc9g79jnd69d9mjf3fwm4bdfdyhynzf-hat-trie-0.7.1 \
  /nix/store/0894srgc0kcyl53asp7mjny5cwi4yvr2-kvrocks-2.15.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511656-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/mc4c3fklrwlyn2cf2phwl579qqains2d-hat-trie-0.7.1 \
  /nix/store/dq1k1xmfx20l3cc0h7j37y9a9sf94hsx-kvrocks-2.15.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511656-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/x9p63a5zimlcx3192f0nvkv5h088njml-hat-trie-0.7.1 \
  /nix/store/lggshhdprhlikzn63q38nx7gx62nilcc-kvrocks-2.15.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- hat-trie
- kvrocks

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- hat-trie
- kvrocks

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- hat-trie
- kvrocks

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- hat-trie
- kvrocks
