From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: 2.48.0 -> 2.48.1
Date: Fri, 18 Jul 2025 23:16:48 +0000
Message-ID: <426518.c3091230152@nixpkgs.nixlore.dev>
In-Reply-To: <426518@nixpkgs.nixlore.dev>
References: <426518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426518#issuecomment-3091230152
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 426518`
Commit: [`6f71d58f5514dbf51783c126a24132d720b85557`](https://github.com/NixOS/nixpkgs/commit/6f71d58f5514dbf51783c126a24132d720b85557) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6f71d58f5514dbf51783c126a24132d720b85557..pull/426518/head))
Merge: [`69531757b990a21c268993fa37c06a08d26a3bef`](https://github.com/NixOS/nixpkgs/commit/69531757b990a21c268993fa37c06a08d26a3bef)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16381974978

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-426518-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wqjl0b4rr40vv7rwxns56mggx9p0i13j-fastfetch-2.48.1 \
  /nix/store/9rbgr2ffrwqllw4w52c8jch9zzj4h3yp-fastfetch-2.48.1-man \
  /nix/store/nblz41r0djw8b4nq3g6ha3rsldjnbxxf-fastfetch-2.48.1 \
  /nix/store/hwxkkljgypi6831ap8w34hq612v4kxlc-fastfetch-2.48.1-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-426518-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gqrmcihm2flsypx5630vva7yc6h0valz-fastfetch-2.48.1 \
  /nix/store/g2b8w250s8a6j5pasi6f5vawzhsxz700-fastfetch-2.48.1-man \
  /nix/store/ckzmix5si6b1gv0va6dd1arqc5q0vyrx-fastfetch-2.48.1 \
  /nix/store/93wmxlxf81dljx7vsza8im7i5qrgsh7s-fastfetch-2.48.1-man
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-426518-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jbjjihqp43p0zbpwczvyv43g4hh3cc9f-fastfetch-2.48.1 \
  /nix/store/l820sl0i2dk2l8f052fal2l75i8y6iil-fastfetch-2.48.1-man \
  /nix/store/r9xsagzkwip4cy5156yixb9fg6q0fd73-fastfetch-2.48.1 \
  /nix/store/nj3hza9ymisv64sr0v1sbgc2i6qsjc94-fastfetch-2.48.1-man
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
