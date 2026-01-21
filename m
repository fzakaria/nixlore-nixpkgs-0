From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] radicle-httpd: 0.22.0 -> 0.23.0
Date: Wed, 21 Jan 2026 19:10:12 +0000
Message-ID: <482381.c3780691640@nixpkgs.nixlore.dev>
In-Reply-To: <482381@nixpkgs.nixlore.dev>
References: <482381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482381#issuecomment-3780691640
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482381 -a radicle-httpd.tests`
Commit: [`8af27d9c8d9f7c198e6ec91b94c9821afa9755f0`](https://github.com/NixOS/nixpkgs/commit/8af27d9c8d9f7c198e6ec91b94c9821afa9755f0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8af27d9c8d9f7c198e6ec91b94c9821afa9755f0..pull/482381/head))
Merge: [`ddd7a027b70f3f4e53da84c1ba0da9e967e8d82e`](https://github.com/NixOS/nixpkgs/commit/ddd7a027b70f3f4e53da84c1ba0da9e967e8d82e)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/21221815571

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-482381-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/54k89zf88a1nkp1wlg6mfgxhfrzxfhmg-radicle-explorer-0.23.0 \
  /nix/store/j4grbidvv09sr5zmq9lak6g2sbqcd4is-radicle-httpd-0.23.0 \
  /nix/store/jx4jhsbzd94580rmlfzvyfipmxzb9jvk-vm-test-run-radicle
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-482381-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/q9gxvkz5avk60a6ccvad5dc3ri1cd3cr-radicle-explorer-0.23.0 \
  /nix/store/kcwahscc1hxsgb53wvl26d3gapskb2l1-radicle-httpd-0.23.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-482381-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1zqw2fva0b2csngdni74k1x0cjgz9yw2-radicle-explorer-0.23.0 \
  /nix/store/8nzivwwz611ffhs1wp2127wzqnw7v5k4-radicle-httpd-0.23.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-482381-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/g58k54ghjmfqixa3m88z9nvnyzphp3xb-radicle-explorer-0.23.0 \
  /nix/store/8c51p0x2204l34qh2dmz64pwjmgppyff-radicle-httpd-0.23.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- radicle-explorer
- radicle-httpd
- radicle-httpd.tests.radicle

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd

  :grey_question: 1 package not supported by the current system:

- radicle-httpd.tests.radicle

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd

  :grey_question: 1 package not supported by the current system:

- radicle-httpd.tests.radicle

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd

  :grey_question: 1 package not supported by the current system:

- radicle-httpd.tests.radicle
