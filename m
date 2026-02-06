From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uiua: 0.17.3 -> 0.18.0; uiua-unstable: 0.18.0-dev.4 -> 0.18.0
Date: Fri, 06 Feb 2026 18:47:53 +0000
Message-ID: <487712.c3862044632@nixpkgs.nixlore.dev>
In-Reply-To: <487712@nixpkgs.nixlore.dev>
References: <487712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487712#issuecomment-3862044632
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 487712 -a uiua.tests -a uiua-unstable.tests`
Commit: [`353ed1e9405c2b6d2890ff2f8a5989e0241cd7a5`](https://github.com/NixOS/nixpkgs/commit/353ed1e9405c2b6d2890ff2f8a5989e0241cd7a5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/353ed1e9405c2b6d2890ff2f8a5989e0241cd7a5..pull/487712/head))
Merge: [`627bff18f6a18650301c0cc592c3ad965b6e3d3a`](https://github.com/NixOS/nixpkgs/commit/627bff18f6a18650301c0cc592c3ad965b6e3d3a)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/21761211133

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-487712-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7ajga7p05p6lmmynm7y9q37435zx66qj-uiua-0.18.0 \
  /nix/store/yqahi0mpib3l9d8kw0xgx96qxk5lk9zm-uiua-test-run \
  /nix/store/32wnkhl46cyqk4cslqjk0sh9dcy0hxcq-uiua386-0.18.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-487712-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1raxaqhhfw7g4q0lk8v5l2h6bc1ha5mv-uiua-0.18.0 \
  /nix/store/vyi0z908hjaxgkkwhv0m1mkcd5bi831k-uiua-test-run \
  /nix/store/gmqiyfvly5lbgdw5z34j7sd5z340yh9x-uiua386-0.18.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-487712-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4vgv9lrc2i0vq651m1lw1qjqaz12jm2s-uiua-0.18.0 \
  /nix/store/17vpd8igmj7v21ida6zhif70ydricqda-uiua-test-run \
  /nix/store/p318xply5bpgnnwkgjbp8r91m683dkxg-uiua386-0.18.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-487712-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qn8ihdhnrzx8rvmk5ayk41fkvxszj7qz-uiua-0.18.0 \
  /nix/store/4z2fmq8pgvdwrrv1xj1144p05rfc2n1x-uiua-test-run \
  /nix/store/b45qqb1ryapbyidpqnhzkz2xy89avxi2-uiua386-0.18.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- uiua (uiua-unstable)
- uiua.tests.run (uiua-unstable.tests.run)
- uiua386

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- uiua (uiua-unstable)
- uiua.tests.run (uiua-unstable.tests.run)
- uiua386

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- uiua (uiua-unstable)
- uiua.tests.run (uiua-unstable.tests.run)
- uiua386

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- uiua (uiua-unstable)
- uiua.tests.run (uiua-unstable.tests.run)
- uiua386
