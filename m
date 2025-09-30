From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] smtp4dev: 3.10.2 -> 3.10.3
Date: Tue, 30 Sep 2025 11:34:09 +0000
Message-ID: <447448.c3351565957@nixpkgs.nixlore.dev>
In-Reply-To: <447448@nixpkgs.nixlore.dev>
References: <447448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447448#issuecomment-3351565957
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 447448`
Commit: [`1287b306971e96d23f8d7886307f786ba476ffdc`](https://github.com/NixOS/nixpkgs/commit/1287b306971e96d23f8d7886307f786ba476ffdc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1287b306971e96d23f8d7886307f786ba476ffdc..pull/447448/head))
Merge: [`a7e0c82daeeda9d0268e5b304eef266a8abb87c0`](https://github.com/NixOS/nixpkgs/commit/a7e0c82daeeda9d0268e5b304eef266a8abb87c0)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18128158786

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-447448-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/97lc0vl89ka12l5z1sb6q2f8i1y56pji-smtp4dev-3.10.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-447448-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9j7mcxhi7dsn3qjxwirgwylzxbf75b5k-smtp4dev-3.10.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-447448-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/95jxaa588adh94d3x9mv5nkbs9pk3fhy-smtp4dev-3.10.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-447448-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/xsxkjsvqnd7qna0py2nfjpwjcwlywrhc-smtp4dev-3.10.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- smtp4dev

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- smtp4dev

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- smtp4dev

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- smtp4dev
