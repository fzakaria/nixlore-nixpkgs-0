From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edlin: 2.21 -> 2.24
Date: Sun, 03 May 2026 05:08:29 +0000
Message-ID: <516035.c4365442730@nixpkgs.nixlore.dev>
In-Reply-To: <516035@nixpkgs.nixlore.dev>
References: <516035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516035#issuecomment-4365442730
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516035`
Commit: [`f886041658c5dd5ab78726bd28eb98f571391500`](https://github.com/NixOS/nixpkgs/commit/f886041658c5dd5ab78726bd28eb98f571391500) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f886041658c5dd5ab78726bd28eb98f571391500..pull/516035/head))
Merge: [`6a81bc0c2621315c03bbca500847f38f1cfafeab`](https://github.com/NixOS/nixpkgs/commit/6a81bc0c2621315c03bbca500847f38f1cfafeab)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25270409641

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516035-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/xl71is9zn6q7jgdivnzcbpgzgxbxs70m-edlin-2.24
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516035-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/w37dfl6w6rf0cnsym50b3vpvi9acvq2m-edlin-2.24
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516035-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/anmyn95ybscs1lmk0s9m8g1f9d7r17fs-edlin-2.24
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516035-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/m8c0djr0973s2nky8ypzqfsdbylw545n-edlin-2.24
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- edlin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- edlin

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- edlin

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- edlin
