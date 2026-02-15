From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uiua{,-unstable}: 0.18.0 -> 0.18.1
Date: Sun, 15 Feb 2026 13:23:57 +0000
Message-ID: <490576.c3904441137@nixpkgs.nixlore.dev>
In-Reply-To: <490576@nixpkgs.nixlore.dev>
References: <490576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490576#issuecomment-3904441137
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 490576 -a uiua.tests -a uiua-unstable.tests`
Commit: [`9186b3f69c8b2a5387fc4c2dfd0585820e7a1439`](https://github.com/NixOS/nixpkgs/commit/9186b3f69c8b2a5387fc4c2dfd0585820e7a1439) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9186b3f69c8b2a5387fc4c2dfd0585820e7a1439..pull/490576/head))
Merge: [`fbadaa36f74ad6f43da53bdc0e76a735ca734200`](https://github.com/NixOS/nixpkgs/commit/fbadaa36f74ad6f43da53bdc0e76a735ca734200)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/22036231486

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-490576-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qfh26z04iy16ldi67sfkrws9x3rhryvk-uiua-0.18.1 \
  /nix/store/zvb2999vhvqvw5a72h0nnqx943xc8j9v-uiua-test-run \
  /nix/store/ddx09d12la01gc35imzfrz5lkd3ssgcg-uiua386-0.18.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-490576-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/q84ha72qlvlcxj0i3c723ahg0bb8ncbb-uiua-0.18.1 \
  /nix/store/fml77aaqis8cah3a9smccs3gf01vs18x-uiua-test-run \
  /nix/store/jg45pf81nqb1dqlfaa5djsfkwh7j53kc-uiua386-0.18.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-490576-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/j0bbc4ljy9nw7yjpy6jvgn8y0ps37zbn-uiua-0.18.1 \
  /nix/store/61xb4ign91bjadlawc5cjlxxvpxzaz97-uiua-test-run \
  /nix/store/80mqh26zcavbhdmqxpc1zpplhgmyfxdr-uiua386-0.18.1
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
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- uiua (uiua-unstable)
- uiua.tests.run (uiua-unstable.tests.run)
- uiua386
