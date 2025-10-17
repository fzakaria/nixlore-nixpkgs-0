From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zipline: 4.3.1 -> 4.3.2
Date: Fri, 17 Oct 2025 10:17:01 +0000
Message-ID: <452880.c3414815138@nixpkgs.nixlore.dev>
In-Reply-To: <452880@nixpkgs.nixlore.dev>
References: <452880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452880#issuecomment-3414815138
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452880 -a zipline.tests`
Commit: [`cf90bfb7e111f3939af166cfde8e6b0f49abd899`](https://github.com/NixOS/nixpkgs/commit/cf90bfb7e111f3939af166cfde8e6b0f49abd899) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cf90bfb7e111f3939af166cfde8e6b0f49abd899..pull/452880/head))
Merge: [`173c7938364646b778a8197da56eff228c80c58b`](https://github.com/NixOS/nixpkgs/commit/173c7938364646b778a8197da56eff228c80c58b)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18589389636

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452880-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/r9jxpp2pm5wz9g65a0d05ly7vy1fbjbl-pkgs-lib-formats-tests
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452880-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ljifajzhca2f76s50i04sysv67jdhvy6-pkgs-lib-formats-tests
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

  :x: 2 packages failed to build:

- zipline
- zipline.tests.zipline

  :white_check_mark: 1 package built:

- tests.pkgs-lib

---
### `aarch64-linux`

  :x: 1 package failed to build:

- zipline

  :x: 1 package still failing to build (also failed on master):

- zipline.tests.zipline

  :white_check_mark: 1 package built:

- tests.pkgs-lib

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
