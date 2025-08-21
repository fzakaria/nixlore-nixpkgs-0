From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] hyfetch: 1.99.0 -> 2.0.1, add versionCheckHook, add updateScript, adopt
Date: Thu, 21 Aug 2025 19:23:03 +0000
Message-ID: <435632.c3211811056@nixpkgs.nixlore.dev>
In-Reply-To: <435632@nixpkgs.nixlore.dev>
References: <435632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435632#issuecomment-3211811056
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 435632`
Commit: [`c09501bc4d5d1a84b60359fd25a98615613bcaf3`](https://github.com/NixOS/nixpkgs/commit/c09501bc4d5d1a84b60359fd25a98615613bcaf3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c09501bc4d5d1a84b60359fd25a98615613bcaf3..pull/435632/head))
Merge: [`e2d259e8dc2e28294f25f035270f7be3d26e0915`](https://github.com/NixOS/nixpkgs/commit/e2d259e8dc2e28294f25f035270f7be3d26e0915)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17136623082

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-435632-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bp6xrarazhn6lfk1ns939dv8dmq73c2v-hyfetch-2.0.1 \
  /nix/store/677gjnr4xrchq717qinfii40b7nvfsln-hyfetch-2.0.1-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-435632-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vxahyih639hs10isc26a9fxdcq52kpw1-hyfetch-2.0.1 \
  /nix/store/5pyvmsk1b22x5s67xk1c2lwqkzlxrqji-hyfetch-2.0.1-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-435632-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sg2m3ns3a0cjgn10x7vaq4ph7db25k1a-hyfetch-2.0.1 \
  /nix/store/h6pvi4r9ynflkniaggwjgsnsby5ssrvg-hyfetch-2.0.1-man
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- hyfetch
- hyfetch.man

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- hyfetch
- hyfetch.man

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- hyfetch
- hyfetch.man

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- hyfetch
- hyfetch.man
