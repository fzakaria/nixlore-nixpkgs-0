From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/35] yarn-berry: 4.13.0 -> 4.14.1
Date: Wed, 29 Apr 2026 22:38:32 +0000
Message-ID: <513745.c4348036788@nixpkgs.nixlore.dev>
In-Reply-To: <513745@nixpkgs.nixlore.dev>
References: <513745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513745#issuecomment-4348036788
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## ⚠️ The packages below depend on electron which on Linux is built from source and in this PR will need a rebuild but it takes more than 6 hours so it hits the nixpkgs-review-gha timeout. I made special derivations where I test the patches that depend on electron from hydra and they succeed:

- [affine](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25131701760)
- [joplin-desktop](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25131636676)
- [r2modman](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25132719441)
- [ytmdesktop](https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25131681421)

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513745 -p ytmdesktop -p affine -p joplin-desktop -p r2modman`
Commit: [`ac13b13b73c8b324f5dc1034e19aca04c348ca10`](https://github.com/NixOS/nixpkgs/commit/ac13b13b73c8b324f5dc1034e19aca04c348ca10) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ac13b13b73c8b324f5dc1034e19aca04c348ca10..pull/513745/head))
Merge: [`b7d91cc1a55038dad9e4671f52a4fa3cac430399`](https://github.com/NixOS/nixpkgs/commit/b7d91cc1a55038dad9e4671f52a4fa3cac430399)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/25133650481

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513745-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/dq3lfx2hwmnisgz8f81s82ks0w8x5lxi-affine-0.26.4 \
  /nix/store/iyd0yn7qdk7qmz81khqianzjlirqv8k1-joplin-desktop-3.5.13 \
  /nix/store/slclr8aqhjp8qvjlhvb9q14mdjkbk29r-r2modman-3.2.15 \
  /nix/store/pp545vvh8ibg69hnx8p8yr8i9mdj73nw-ytmdesktop-2.0.11
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513745-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/7qmzm6wxw0chl5nvp5xs9iy5v415j63q-affine-0.26.4 \
  /nix/store/vw6g517zw30jq4zaf55k8p362w7gg8f6-joplin-desktop-3.5.13 \
  /nix/store/hda02rvw0zs7w9zv3mskqifq3hp6hki8-r2modman-3.2.15 \
  /nix/store/37n5zhvqfb2wf13dv1704rzyj90dgmj9-ytmdesktop-2.0.11
```
---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- affine
- joplin-desktop
- r2modman
- ytmdesktop

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- affine
- joplin-desktop
- r2modman
- ytmdesktop
