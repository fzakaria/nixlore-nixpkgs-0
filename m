From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zipline: 4.3.1 -> 4.3.2
Date: Fri, 17 Oct 2025 11:42:32 +0000
Message-ID: <452880.c3415162408@nixpkgs.nixlore.dev>
In-Reply-To: <452880@nixpkgs.nixlore.dev>
References: <452880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452880#issuecomment-3415162408
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452880 -a zipline.tests`
Commit: [`864e7fc2a30054896db41a225b726cc80c5ea5c1`](https://github.com/NixOS/nixpkgs/commit/864e7fc2a30054896db41a225b726cc80c5ea5c1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/864e7fc2a30054896db41a225b726cc80c5ea5c1..pull/452880/head))
Merge: [`e1f04f3793563602c28dbbaedaf57149e3d06f63`](https://github.com/NixOS/nixpkgs/commit/e1f04f3793563602c28dbbaedaf57149e3d06f63)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18591388738

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452880-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/r9jxpp2pm5wz9g65a0d05ly7vy1fbjbl-pkgs-lib-formats-tests \
  /nix/store/7l2dimxyv3hzwarmhn4cd0vjfib3n8ng-zipline-4.3.2 \
  /nix/store/zj9paqzixrz4cfrqzmhplqd8rmxzxlch-vm-test-run-zipline
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452880-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ljifajzhca2f76s50i04sysv67jdhvy6-pkgs-lib-formats-tests \
  /nix/store/2wf9y2f7bfscb65wqyxjxgb9zb7bb3xp-zipline-4.3.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-452880-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ilxbpv28lwypw0sj20dl09rq04qlx231-pkgs-lib-formats-tests
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-452880-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6ykd0g1s3f3xci46y0gghz1nian6rlvl-pkgs-lib-formats-tests
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- tests.pkgs-lib
- zipline
- zipline.tests.zipline

---
### `aarch64-linux`

  :x: 1 package still failing to build (also failed on master):

- zipline.tests.zipline

  :white_check_mark: 2 packages built:

- tests.pkgs-lib
- zipline

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package still failing to build (also failed on master):

- zipline.tests.zipline

  :white_check_mark: 1 package built:

- tests.pkgs-lib

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package still failing to build (also failed on master):

- zipline.tests.zipline

  :white_check_mark: 1 package built:

- tests.pkgs-lib
