From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uiua-unstable: 0.17.3 -> 0.18.0-dev.2
Date: Tue, 04 Nov 2025 12:34:20 +0000
Message-ID: <456017.c3485766091@nixpkgs.nixlore.dev>
In-Reply-To: <456017@nixpkgs.nixlore.dev>
References: <456017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456017#issuecomment-3485766091
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456017 -a uiua-unstable.tests`
Commit: [`b908427a514e8df2ea232aaa92be10d805ae151e`](https://github.com/NixOS/nixpkgs/commit/b908427a514e8df2ea232aaa92be10d805ae151e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b908427a514e8df2ea232aaa92be10d805ae151e..pull/456017/head))
Merge: [`29804ad4728629ebd5de11e9748b17b05e51f94c`](https://github.com/NixOS/nixpkgs/commit/29804ad4728629ebd5de11e9748b17b05e51f94c)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19067978831

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456017-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gp9d1f859bisir6k4f674mz7rav0hayi-uiua-0.18.0-dev.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456017-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yyvy4zk3vy9zbzcbf1gla32xbij3kn2b-uiua-0.18.0-dev.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456017-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hy364xzp0adw5acb3jfkj5aansd0gl9s-uiua-0.18.0-dev.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456017-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mivl77yf7nakkdn7pzsp4nq0fnrfa3c1-uiua-0.18.0-dev.2
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- uiua-unstable.tests.run

  :white_check_mark: 1 package built:

- uiua-unstable

---
### `aarch64-linux`

  :x: 1 package failed to build:

- uiua-unstable.tests.run

  :white_check_mark: 1 package built:

- uiua-unstable

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- uiua-unstable.tests.run

  :white_check_mark: 1 package built:

- uiua-unstable

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- uiua-unstable.tests.run

  :white_check_mark: 1 package built:

- uiua-unstable
