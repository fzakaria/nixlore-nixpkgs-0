From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_[Backport_release-25.05]_radicle-httpd:_0.19.1_?= =?utf-8?q?=E2=86=92_0.20.0?=
Date: Mon, 18 Aug 2025 16:49:05 +0000
Message-ID: <434758.c3197689884@nixpkgs.nixlore.dev>
In-Reply-To: <434758@nixpkgs.nixlore.dev>
References: <434758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434758#issuecomment-3197689884
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434758`
Commit: [`e8af78d5ea2908ede099bcda5a26dfba9235e18b`](https://github.com/NixOS/nixpkgs/commit/e8af78d5ea2908ede099bcda5a26dfba9235e18b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e8af78d5ea2908ede099bcda5a26dfba9235e18b..pull/434758/head))
Merge: [`70621752a7bc36b7dd64e6f15a19e592893abc5e`](https://github.com/NixOS/nixpkgs/commit/70621752a7bc36b7dd64e6f15a19e592893abc5e)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17046609264

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434758-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nzjsaxsacvdd12csm3k63bm7s40b3bga-radicle-explorer-0.20.0 \
  /nix/store/f5hic72j4am3sg2hyifq9grnsa7mwfig-radicle-httpd-0.20.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434758-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/c61s251hwgs9z3p9wfkg8pyz55jg1ls3-radicle-explorer-0.20.0 \
  /nix/store/7ki62wq5qxn9j22yqq5fxcysalxrkr7m-radicle-httpd-0.20.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434758-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dpg2w54zqvzgi146ykraqlm6vzy4y41j-radicle-explorer-0.20.0 \
  /nix/store/gx7fglr1bp7hq7h98ykgqwl4d7cqpbh7-radicle-httpd-0.20.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd
