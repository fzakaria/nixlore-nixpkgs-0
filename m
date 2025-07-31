From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: 2.48.1 -> 2.49.0
Date: Thu, 31 Jul 2025 12:35:54 +0000
Message-ID: <429831.c3139790464@nixpkgs.nixlore.dev>
In-Reply-To: <429831@nixpkgs.nixlore.dev>
References: <429831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429831#issuecomment-3139790464
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 429831`
Commit: [`c7bee850b3b6ea3bea2f3f1373216bcca2631b70`](https://github.com/NixOS/nixpkgs/commit/c7bee850b3b6ea3bea2f3f1373216bcca2631b70) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c7bee850b3b6ea3bea2f3f1373216bcca2631b70..pull/429831/head))
Merge: [`1205a4718da95467a9428b700187e57a7e8ebbc0`](https://github.com/NixOS/nixpkgs/commit/1205a4718da95467a9428b700187e57a7e8ebbc0)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16648906906

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-429831-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/baklmz9hz4pb68idgr507wpvly4qmcmy-fastfetch-2.49.0 \
  /nix/store/7a5xk0krwnlfhfwgvqa2yym4a8fnd2ks-fastfetch-2.49.0-man \
  /nix/store/hfx8iq7cfll5q72vivpvb60i6yc36bkm-fastfetch-2.49.0 \
  /nix/store/dblmfc5ih50cx861ink07krgf9likcjp-fastfetch-2.49.0-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-429831-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/c6p4mipbdjxpm72rqz1mf2a1k9vm9qm9-fastfetch-2.49.0 \
  /nix/store/v7d0m08qb9n4nsiz7cdbcihq1mfwq4pr-fastfetch-2.49.0-man \
  /nix/store/lh6c23w2j3xl7ixz08cr4352rwqwy4qw-fastfetch-2.49.0 \
  /nix/store/iqbvn7nn6h60lhrnfgndmpp3fmp4nxm8-fastfetch-2.49.0-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-429831-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7a6wfis453i4sdlz39iqgymsdbj70qwp-fastfetch-2.49.0 \
  /nix/store/7vhl70wc2q6vd827bnh6qni82qj76bfh-fastfetch-2.49.0-man \
  /nix/store/3mww82ip2wb0cg3khi9h1mvvrwpixsvy-fastfetch-2.49.0 \
  /nix/store/4grwxdapdhm3kb4sl306ypv37k0i818z-fastfetch-2.49.0-man
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- fastfetch
- fastfetch.man
- fastfetchMinimal
- fastfetchMinimal.man
