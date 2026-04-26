From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prettier: pin yarn-berry_4 to 4.9.2
Date: Sun, 26 Apr 2026 16:42:28 +0000
Message-ID: <513733.c4322504755@nixpkgs.nixlore.dev>
In-Reply-To: <513733@nixpkgs.nixlore.dev>
References: <513733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513733#issuecomment-4322504755
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513733`
Commit: [`5dce6e2b39b4bc7e406aa1e8a24c86bd73193b9c`](https://github.com/NixOS/nixpkgs/commit/5dce6e2b39b4bc7e406aa1e8a24c86bd73193b9c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5dce6e2b39b4bc7e406aa1e8a24c86bd73193b9c..pull/513733/head))
Merge: [`63e9d94f18a7a1caed46921dd0e56d4b9589301d`](https://github.com/NixOS/nixpkgs/commit/63e9d94f18a7a1caed46921dd0e56d4b9589301d)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/24961598367

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513733-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/5hvx2lvndzhfwgg1yckkgmhvqixm77n0-prettybat-2024.08.24-unstable-2025-02-22 \
  /nix/store/sfgzqiny67al527rmmzdycgzcvxp55ym-prettier-3.6.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513733-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/nqyb8q6bkvy1wv3r7j8ilcqm5q6hzlql-prettybat-2024.08.24-unstable-2025-02-22 \
  /nix/store/4v2qm3503gl7d0pq82ppbppfbw1fyk5l-prettier-3.6.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513733-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/9qjkwq13kq8frgnrjgbhsqkz3gz437vr-prettybat-2024.08.24-unstable-2025-02-22 \
  /nix/store/hqhlkyl5g0f1mjny1g7rdps2i19mmvrj-prettier-3.6.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513733-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/hkxx22gkn2dxrbck6p5kzwqjhk8dad81-prettybat-2024.08.24-unstable-2025-02-22 \
  /nix/store/ra1hgdg9f5jyyck4kvrkk65i5mkcb3v4-prettier-3.6.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- bat-extras.prettybat
- prettier

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- bat-extras.prettybat
- prettier

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- bat-extras.prettybat
- prettier

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- bat-extras.prettybat
- prettier
