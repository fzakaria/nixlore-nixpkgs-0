From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] createrepo_c: 1.2.1 -> 1.2.3
Date: Mon, 11 May 2026 18:06:47 +0000
Message-ID: <519091.c4423449070@nixpkgs.nixlore.dev>
In-Reply-To: <519091@nixpkgs.nixlore.dev>
References: <519091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519091#issuecomment-4423449070
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519091`
Commit: [`712adf72588325f81451f293f90f948836d04b6f`](https://github.com/NixOS/nixpkgs/commit/712adf72588325f81451f293f90f948836d04b6f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/712adf72588325f81451f293f90f948836d04b6f..pull/519091/head))
Merge: [`96ac3f9ff382985e414dde8868d08186ff16c7f6`](https://github.com/NixOS/nixpkgs/commit/96ac3f9ff382985e414dde8868d08186ff16c7f6)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25687359549

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-519091-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/30mg429mdff2mfk6wx8ppaavplihh4b0-createrepo_c-1.2.3 \
  /nix/store/jszmhy52r0vav6lgqcmrgc8pidc67hk7-dnf5-5.2.18.0 \
  /nix/store/lplra3pcgmj5a2fj6ws6q07a4cxqfg4p-dnf5-5.2.18.0-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-519091-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/fcy2js5i8xkmw5ry187qdxcbax1kcw1h-createrepo_c-1.2.3 \
  /nix/store/g4z5qfqr0r1spsm70i6b2l107lr341ab-dnf5-5.2.18.0 \
  /nix/store/1sxbkhj15hq9kyrpd42ry4q3gmfz7cq3-dnf5-5.2.18.0-man
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-519091-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/x11r08qkl2njmhxd62x32ybdmqz5vpzx-createrepo_c-1.2.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-519091-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/acp1qlxp0cjb8iv968rl9q1np2skprmb-createrepo_c-1.2.3
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- createrepo_c
- dnf5
- dnf5.man

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- createrepo_c
- dnf5
- dnf5.man

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- createrepo_c

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- createrepo_c
