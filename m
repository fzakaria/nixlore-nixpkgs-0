From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jujutsu: 0.37.0 -> 0.38.0
Date: Thu, 05 Feb 2026 15:20:14 +0000
Message-ID: <487261.c3854346128@nixpkgs.nixlore.dev>
In-Reply-To: <487261@nixpkgs.nixlore.dev>
References: <487261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487261#issuecomment-3854346128
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 487261`
Commit: [`80d2eb6b739def1b8a86d58fdae14bb26d0db0fe`](https://github.com/NixOS/nixpkgs/commit/80d2eb6b739def1b8a86d58fdae14bb26d0db0fe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/80d2eb6b739def1b8a86d58fdae14bb26d0db0fe..pull/487261/head))
Merge: [`2879a0dbbcdc510e62bb5a7a0c0ecd572c54c2e6`](https://github.com/NixOS/nixpkgs/commit/2879a0dbbcdc510e62bb5a7a0c0ecd572c54c2e6)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/21716168941

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-487261-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/y1lny93ghf196hg9b6rmsw061k7rf1xq-ctags-lsp-0.10.2 \
  /nix/store/9ngldfz0fp5iphnh7b2mgjbgn8i18bn0-jujutsu-0.38.0 \
  /nix/store/l8dy4i2w3qy3w6qrzyfc1hcrvrn0711v-lazyjj-0.6.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-487261-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/68gmss387cfzi2nd15p0ml60nw9hhsfg-ctags-lsp-0.10.2 \
  /nix/store/n4w217082spc4v3m64axqkvk14bwg7l5-jujutsu-0.38.0 \
  /nix/store/fgsxpih803xb7i3shrxxgm30dklml27s-lazyjj-0.6.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-487261-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8v2gk9gj8b2rlqs88gqh5mxzr1qbsl6m-ctags-lsp-0.10.2 \
  /nix/store/jjyhca8bymk8zvgc65q5cy19wm9pqkmd-jujutsu-0.38.0 \
  /nix/store/ka697v39fmyxk3r0mxk71m3x7nxrikps-lazyjj-0.6.1
```
---
### `x86_64-linux`

  :x: 1 package still failing to build (also failed on master):

- jj-fzf

  :white_check_mark: 3 packages built:

- ctags-lsp
- jujutsu
- lazyjj

---
### `aarch64-linux`

  :x: 1 package still failing to build (also failed on master):

- jj-fzf

  :white_check_mark: 3 packages built:

- ctags-lsp
- jujutsu
- lazyjj

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package still failing to build (also failed on master):

- jj-fzf

  :white_check_mark: 3 packages built:

- ctags-lsp
- jujutsu
- lazyjj
