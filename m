From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: 2.26.2 -> 2.28.1
Date: Wed, 13 May 2026 18:37:03 +0000
Message-ID: <518998.c4444165511@nixpkgs.nixlore.dev>
In-Reply-To: <518998@nixpkgs.nixlore.dev>
References: <518998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518998#issuecomment-4444165511
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518998`
Commit: [`8748bfbf029d65541a4d754521bb386b13e5abf5`](https://github.com/NixOS/nixpkgs/commit/8748bfbf029d65541a4d754521bb386b13e5abf5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8748bfbf029d65541a4d754521bb386b13e5abf5..pull/518998/head))
Merge: [`5b35cc1e9afc469f6475fb3e12d640281120ac17`](https://github.com/NixOS/nixpkgs/commit/5b35cc1e9afc469f6475fb3e12d640281120ac17)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25817823627

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518998-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/bgqya0k6zl0q9jyg8fx3szxzz8hbmdy8-conan-2.28.1 \
  /nix/store/fgfspd3lkgl5w1jb7lq2bn9kf6630r8z-conan-2.28.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518998-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/2c98b7jphp971x052abik446qca2gmak-conan-2.28.1 \
  /nix/store/4g9ldf2gy2x5v7i85slkbbkbzs6m3vcv-conan-2.28.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518998-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/5nbsl9a8169f159s8sdx8fi646y0m9ri-conan-2.28.1 \
  /nix/store/j3q6vayfx2mzd3hhpc1j7m8haryia8dk-conan-2.28.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518998-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/z56fyppqzrmh1lcbiv12ixw7yc8v8224-conan-2.28.1 \
  /nix/store/yy1jj30wvb8jk8cy1qa692609s9f3l0y-conan-2.28.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- conan
- conan.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- conan
- conan.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- conan
- conan.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- conan
- conan.dist
