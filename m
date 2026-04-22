From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-25.11] nuclei: 3.5.1 -> 3.8.0
Date: Wed, 22 Apr 2026 15:37:23 +0000
Message-ID: <512431.c4297626874@nixpkgs.nixlore.dev>
In-Reply-To: <512431@nixpkgs.nixlore.dev>
References: <512431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512431#issuecomment-4297626874
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512431`
Commit: [`d94bf91c4cc6139cc6916da86c0790b8be13c0ec`](https://github.com/NixOS/nixpkgs/commit/d94bf91c4cc6139cc6916da86c0790b8be13c0ec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d94bf91c4cc6139cc6916da86c0790b8be13c0ec..pull/512431/head))
Merge: [`e8e6d32575b5a4d894aca692fe1c2bc9856a4de2`](https://github.com/NixOS/nixpkgs/commit/e8e6d32575b5a4d894aca692fe1c2bc9856a4de2)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/24786952724

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512431-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/4i8z1gf8n36gafhgxbiimzqxnzxp7ynk-nuclei-3.8.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512431-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/mb49y3k0bkb9pc7a5r9cgm9ycj55gnpg-nuclei-3.8.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512431-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/sr21ix9sm4162j2prac3dlhdql2pp8aw-nuclei-3.8.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512431-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/vbsvapsysfva6lzg14zv64rszwxl2ga9-nuclei-3.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nuclei

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nuclei

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nuclei

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nuclei
