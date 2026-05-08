From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lokinet: fix build, 0.9.13 -> 0.9.14
Date: Fri, 08 May 2026 21:21:41 +0000
Message-ID: <518187.c4409954087@nixpkgs.nixlore.dev>
In-Reply-To: <518187@nixpkgs.nixlore.dev>
References: <518187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518187#issuecomment-4409954087
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518187`
Commit: [`81c9c36f5f8acf4df976e32d2fe44d4960bfc065`](https://github.com/NixOS/nixpkgs/commit/81c9c36f5f8acf4df976e32d2fe44d4960bfc065) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/81c9c36f5f8acf4df976e32d2fe44d4960bfc065..pull/518187/head))
Merge: [`3b8e4ec3f156f722ec0f8a8d3aa8693b91110309`](https://github.com/NixOS/nixpkgs/commit/3b8e4ec3f156f722ec0f8a8d3aa8693b91110309)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25579692628

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518187-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/iv4akka5s6rcmavknfswywjbliv9c995-lokinet-0.9.14
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518187-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/6d3rx1sbiswbpkh25jcbqmij818z8zlg-lokinet-0.9.14
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lokinet

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lokinet

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
