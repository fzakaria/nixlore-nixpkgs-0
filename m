From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kristall: 0.3 -> 0.4
Date: Fri, 22 May 2026 19:47:13 +0000
Message-ID: <523131.c4522242317@nixpkgs.nixlore.dev>
In-Reply-To: <523131@nixpkgs.nixlore.dev>
References: <523131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523131#issuecomment-4522242317
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523131`
Commit: [`4389f432eb8407b9a2e1b711d43b279dbd424ce3`](https://github.com/NixOS/nixpkgs/commit/4389f432eb8407b9a2e1b711d43b279dbd424ce3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4389f432eb8407b9a2e1b711d43b279dbd424ce3..pull/523131/head))
Merge: [`2d3d643630b82e3acaa34e4d71aff177ccdc7c88`](https://github.com/NixOS/nixpkgs/commit/2d3d643630b82e3acaa34e4d71aff177ccdc7c88)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26308291835

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523131-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/n5gz9rk505b8gcgpfvmn0kc7v6angcq2-kristall-0.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523131-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/x520ipjn21gaf2nnifdzhm9dqs7gpy5j-kristall-0.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523131-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/fmiisd263873r0znndbqr5w1g5ad8l8v-kristall-0.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523131-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/g5yl5qyg01h2v8h2lgb0v0h485s9b3w6-kristall-0.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kristall

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kristall

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- kristall

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- kristall
