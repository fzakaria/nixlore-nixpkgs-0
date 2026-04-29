From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] yarn-berry: 4.13.0 -> 4.14.1
Date: Wed, 29 Apr 2026 20:03:38 +0000
Message-ID: <513745.c4347128921@nixpkgs.nixlore.dev>
In-Reply-To: <513745@nixpkgs.nixlore.dev>
References: <513745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513745#issuecomment-4347128921
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## ⚠️ anki is failing on latest unstable for Darwin: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25079600750

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513745 -p anki`
Commit: [`787490f0408fa31fd7ffd79bec6b8b1cc489d6d5`](https://github.com/NixOS/nixpkgs/commit/787490f0408fa31fd7ffd79bec6b8b1cc489d6d5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/787490f0408fa31fd7ffd79bec6b8b1cc489d6d5..pull/513745/head))
Merge: [`a3dbbd779dbdd453bd6433f917aae186584b7c98`](https://github.com/NixOS/nixpkgs/commit/a3dbbd779dbdd453bd6433f917aae186584b7c98)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25127939413

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513745-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/v5qmr3rw6c4khy5c3is5afwwr57p43m0-anki-25.09.2 \
  /nix/store/hgf5q7ajlds5x2zcxs8514g3g72isygb-anki-25.09.2-doc \
  /nix/store/jl667f3dif8n0gp844v1criy9p1c8i12-anki-25.09.2-lib \
  /nix/store/89p639fkcn9fjsv94pq9212yg2sdv8w8-anki-25.09.2-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513745-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/hrrxyjw8hh7wydi6pa2kkxccv258z4vl-anki-25.09.2 \
  /nix/store/40pl8k92ablrq449wy24wvxgwhk4rxxl-anki-25.09.2-doc \
  /nix/store/dz87x2machdh6vfip77c1fck7y8yymg9-anki-25.09.2-lib \
  /nix/store/xh8mdlbbi0jvvw5hi02406gd4nh0lw2p-anki-25.09.2-man
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- anki
- anki.doc (anki.doc.doc, anki.doc.lib, anki.doc.man)
- anki.lib (anki.lib.doc, anki.lib.lib, anki.lib.man)
- anki.man (anki.man.doc, anki.man.lib, anki.man.man)

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- anki
- anki.doc (anki.doc.doc, anki.doc.lib, anki.doc.man)
- anki.lib (anki.lib.doc, anki.lib.lib, anki.lib.man)
- anki.man (anki.man.doc, anki.man.lib, anki.man.man)

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- anki
- anki.doc (anki.doc.doc, anki.doc.lib, anki.doc.man)
- anki.lib (anki.lib.doc, anki.lib.lib, anki.lib.man)
- anki.man (anki.man.doc, anki.man.lib, anki.man.man)

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- anki
- anki.doc (anki.doc.doc, anki.doc.lib, anki.doc.man)
- anki.lib (anki.lib.doc, anki.lib.lib, anki.lib.man)
- anki.man (anki.man.doc, anki.man.lib, anki.man.man)
