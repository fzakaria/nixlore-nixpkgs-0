From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-plus: fix build
Date: Fri, 29 May 2026 23:16:16 +0000
Message-ID: <524021.c4580590128@nixpkgs.nixlore.dev>
In-Reply-To: <524021@nixpkgs.nixlore.dev>
References: <524021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524021#issuecomment-4580590128
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 524021`
Commit: [`c0272d981a42b01c878e69f82ae86fdb4f692545`](https://github.com/NixOS/nixpkgs/commit/c0272d981a42b01c878e69f82ae86fdb4f692545) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c0272d981a42b01c878e69f82ae86fdb4f692545..pull/524021/head))
Merge: [`61274c8b495e6e17885fdacb6a325a2d3a67a9fe`](https://github.com/NixOS/nixpkgs/commit/61274c8b495e6e17885fdacb6a325a2d3a67a9fe)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26666755885

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-524021-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ynybpqshxzbzpy9wa7vla36f9gzm8h6q-warp-plus-1.2.6-unstable-2025-11-17
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-524021-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/2gryq0903zfsmg1890pdrvvmhdg6q6vz-warp-plus-1.2.6-unstable-2025-11-17
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-524021-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/bpbicg9rv2q4q1znc1shzanq6cc3njm4-warp-plus-1.2.6-unstable-2025-11-17
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-524021-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/cywq28b8hl54jrjmp00ads6imm60fs8l-warp-plus-1.2.6-unstable-2025-11-17
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- warp-plus

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- warp-plus

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- warp-plus

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- warp-plus
