From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] guile-ncurses: fix build, use ncurses5
Date: Thu, 13 Nov 2025 16:38:54 +0000
Message-ID: <461293.c3528682975@nixpkgs.nixlore.dev>
In-Reply-To: <461293@nixpkgs.nixlore.dev>
References: <461293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461293#issuecomment-3528682975
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461293`
Commit: [`cdd8fcd500e1962c95cc0187346f1ce89ac65218`](https://github.com/NixOS/nixpkgs/commit/cdd8fcd500e1962c95cc0187346f1ce89ac65218) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cdd8fcd500e1962c95cc0187346f1ce89ac65218..pull/461293/head))
Merge: [`5ba8012496ce60eddb4cad3e63c8cfe45c17656e`](https://github.com/NixOS/nixpkgs/commit/5ba8012496ce60eddb4cad3e63c8cfe45c17656e)

Logs: https://github.com/nekowinston/nixpkgs-review-gha/actions/runs/19338222728

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461293-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/4rgb414iv8838hw7dnp746sdli6gdbx7-guile-ncurses-3.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461293-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/742a7n24nn97akjirwpiq65s3j7r0bb2-guile-ncurses-3.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-461293-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/h9winw8acq2crs6l4xwdpy3229ka79jc-guile-ncurses-3.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-461293-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/lgj15xplw5nvsybbcjikjwvxr8mfi433-guile-ncurses-3.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- guile-ncurses

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- guile-ncurses

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- guile-ncurses

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- guile-ncurses
