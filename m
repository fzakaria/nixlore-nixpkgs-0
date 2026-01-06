From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bruijn: 0-unstable-2025-11-01 -> 0-unstable-2025-12-07, remove version override
Date: Tue, 06 Jan 2026 15:43:06 +0000
Message-ID: <477471.c3715195196@nixpkgs.nixlore.dev>
In-Reply-To: <477471@nixpkgs.nixlore.dev>
References: <477471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477471#issuecomment-3715195196
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477471`
Commit: [`c5d36d11b5540258f7ac07de4f11fb79fe9a83c4`](https://github.com/NixOS/nixpkgs/commit/c5d36d11b5540258f7ac07de4f11fb79fe9a83c4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c5d36d11b5540258f7ac07de4f11fb79fe9a83c4..pull/477471/head))
Merge: [`755596aaa7ec6b391b1556d765c790ab7ae69552`](https://github.com/NixOS/nixpkgs/commit/755596aaa7ec6b391b1556d765c790ab7ae69552)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20753194642

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-477471-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2wk33nk98lb962lc3ibd2hyl92nxgb90-bruijn-0-unstable-2025-12-07 \
  /nix/store/6lyyirp232n50xyzwl5jq0x4fvj0zap4-bruijn-0-unstable-2025-12-07-data
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-477471-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qnm64795zky6z04v3wzd2vjxdjva6gpd-bruijn-0-unstable-2025-12-07 \
  /nix/store/h57rzfb66lgv13yia9wcch89qla82b61-bruijn-0-unstable-2025-12-07-data
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-477471-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0aym4zacl7hwnhc8kp9pyvnz6p229lz4-bruijn-0-unstable-2025-12-07 \
  /nix/store/4zyd4b5awfl62f5m0ql82mmjq0jrfbl4-bruijn-0-unstable-2025-12-07-data
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- bruijn
- bruijn.data

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- bruijn
- bruijn.data

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- bruijn
- bruijn.data
