From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uiua-unstable: 0.18.0-dev.2 -> 0.18.0-dev.3
Date: Tue, 02 Dec 2025 22:11:42 +0000
Message-ID: <467277.c3604175795@nixpkgs.nixlore.dev>
In-Reply-To: <467277@nixpkgs.nixlore.dev>
References: <467277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467277#issuecomment-3604175795
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467277 -a uiua-unstable.tests`
Commit: [`45ab84bd8f57f9acd0dcc2721919e43096fed335`](https://github.com/NixOS/nixpkgs/commit/45ab84bd8f57f9acd0dcc2721919e43096fed335) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/45ab84bd8f57f9acd0dcc2721919e43096fed335..pull/467277/head))
Merge: [`03e1bc7d45d32440a72b1d11996d23a417331ae4`](https://github.com/NixOS/nixpkgs/commit/03e1bc7d45d32440a72b1d11996d23a417331ae4)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19874508173

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467277-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/k9q7dsrm0j9q8pch7qq5wpr7ydx1fyfs-uiua-0.18.0-dev.3 \
  /nix/store/m8fv2av91p1mnwzkpkbw0y732ybnfckx-uiua-test-run
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-467277-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/b63w8f1aapnmnlfzqg996z3jqviw7j29-uiua-0.18.0-dev.3 \
  /nix/store/013ch0ca8j7qps5gzvfsav6s51fjfsa6-uiua-test-run
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467277-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mybdqkf36v1gvrzqcpz843lm7b5vq82g-uiua-0.18.0-dev.3 \
  /nix/store/hmlrkld228xmm8w8j9mfdj98v0di50va-uiua-test-run
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-467277-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/i6iinj9vdnd0xm2d079yfwaichalkids-uiua-0.18.0-dev.3 \
  /nix/store/72yc2sxg215amvx0hjcxwxp37lsxgrap-uiua-test-run
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- uiua-unstable
- uiua-unstable.tests.run

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- uiua-unstable
- uiua-unstable.tests.run

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- uiua-unstable
- uiua-unstable.tests.run

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- uiua-unstable
- uiua-unstable.tests.run
