From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-ci-local: 4.61.1 -> 4.62.0
Date: Sat, 20 Sep 2025 02:08:52 +0000
Message-ID: <444416.c3314405426@nixpkgs.nixlore.dev>
In-Reply-To: <444416@nixpkgs.nixlore.dev>
References: <444416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444416#issuecomment-3314405426
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444416`
Commit: [`fde105e11f279cca6b8937d81d5c9a8575232ff5`](https://github.com/NixOS/nixpkgs/commit/fde105e11f279cca6b8937d81d5c9a8575232ff5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fde105e11f279cca6b8937d81d5c9a8575232ff5..pull/444416/head))
Merge: [`31b29fa39b681f58ef43370da176b126b55b4652`](https://github.com/NixOS/nixpkgs/commit/31b29fa39b681f58ef43370da176b126b55b4652)

Logs: https://github.com/pineapplehunter/nixpkgs-review-gha/actions/runs/17873823590

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444416-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:dzOG75ufKKljdUzTbGDpTuBmup3/K5RDmr28jb0jHCg=
  ' \
  /nix/store/a32k9hdcxv0mzzs2n6d12g9b4slbljrh-gitlab-ci-local-4.62.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444416-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:dzOG75ufKKljdUzTbGDpTuBmup3/K5RDmr28jb0jHCg=
  ' \
  /nix/store/zl4zbal078nd234sa8a6fx3wi2ig1nki-gitlab-ci-local-4.62.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-444416-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:dzOG75ufKKljdUzTbGDpTuBmup3/K5RDmr28jb0jHCg=
  ' \
  /nix/store/sbflvm7iyw49hzr9qx23ss9is1pk09xa-gitlab-ci-local-4.62.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-444416-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.s.ihavenojob.work/shogo' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  shogo:dzOG75ufKKljdUzTbGDpTuBmup3/K5RDmr28jb0jHCg=
  ' \
  /nix/store/2qcsp0168sfm96x2ifayr98s6jlgxs8f-gitlab-ci-local-4.62.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gitlab-ci-local

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gitlab-ci-local

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gitlab-ci-local

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gitlab-ci-local
