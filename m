From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rusty-man: fix build with gcc 15
Date: Sun, 04 Jan 2026 13:43:27 +0000
Message-ID: <476855.c3708099213@nixpkgs.nixlore.dev>
In-Reply-To: <476855@nixpkgs.nixlore.dev>
References: <476855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476855#issuecomment-3708099213
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476855`
Commit: [`258d26c167351f7ac654c8d0a192aa61ac9a193e`](https://github.com/NixOS/nixpkgs/commit/258d26c167351f7ac654c8d0a192aa61ac9a193e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/258d26c167351f7ac654c8d0a192aa61ac9a193e..pull/476855/head))
Merge: [`43572eebcadb161744fee8a8846a2927e06923a6`](https://github.com/NixOS/nixpkgs/commit/43572eebcadb161744fee8a8846a2927e06923a6)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20693588404

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476855-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/x57mrh2h1zngqyaa4idklfgp467f4q69-rusty-man-0.5.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476855-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ivc05m6lqfsbdbsrmdgpdvcrxa3wsgwm-rusty-man-0.5.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-476855-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/afnr6dk52cpnlfpdrc9q21pp0wyjifjx-rusty-man-0.5.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-476855-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kzhb4wg2xxlgs2lhj5wxhvx1zpf1nqyg-rusty-man-0.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rusty-man

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rusty-man

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- rusty-man

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- rusty-man
