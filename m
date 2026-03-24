From: "nekowinston" <nekowinston@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-25.11] gotosocial: 0.20.0 -> 0.21.2
Date: Tue, 24 Mar 2026 14:17:21 +0000
Message-ID: <503041.c4118669634@nixpkgs.nixlore.dev>
In-Reply-To: <503041@nixpkgs.nixlore.dev>
References: <503041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503041#issuecomment-4118669634
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503041`
Commit: [`7566a705be3f8b21afc767e462bb802f7301b510`](https://github.com/NixOS/nixpkgs/commit/7566a705be3f8b21afc767e462bb802f7301b510) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7566a705be3f8b21afc767e462bb802f7301b510..pull/503041/head))
Merge: [`49e17965fcbec5af3323324f49bdd15bb22b6aaf`](https://github.com/NixOS/nixpkgs/commit/49e17965fcbec5af3323324f49bdd15bb22b6aaf)

Logs: https://github.com/nekowinston/nixpkgs-review-gha/actions/runs/23493002860

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503041-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/758q838d1cfplh0qhv21c3cv6hq59dz6-gotosocial-0.21.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503041-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/c60rjvz3yycj3dyrmsrly97sxzjndsvb-gotosocial-0.21.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-503041-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/p119sbrc32k0szlfxygj8k0rs7qi7ada-gotosocial-0.21.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-503041-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.winston.sh/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:gqpCDffg2eWolOCakuF0FhU0hmPHvOiBy2Z2rpyf8Mg=
  ' \
  /nix/store/8m668waydfw7jpcd7fyys11npng5pysl-gotosocial-0.21.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gotosocial

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gotosocial

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gotosocial

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gotosocial
