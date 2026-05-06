From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] privatebin: 2.0.3 -> 2.0.4
Date: Wed, 06 May 2026 23:01:27 +0000
Message-ID: <517315.c4392834633@nixpkgs.nixlore.dev>
In-Reply-To: <517315@nixpkgs.nixlore.dev>
References: <517315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517315#issuecomment-4392834633
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517315 -a privatebin.tests`
Commit: [`4a1ff960b268b6073e47f8e3c33f3f2e233f10e8`](https://github.com/NixOS/nixpkgs/commit/4a1ff960b268b6073e47f8e3c33f3f2e233f10e8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4a1ff960b268b6073e47f8e3c33f3f2e233f10e8..pull/517315/head))
Merge: [`c49764c8e3df77e061f0e2035fb7b430ecbd631d`](https://github.com/NixOS/nixpkgs/commit/c49764c8e3df77e061f0e2035fb7b430ecbd631d)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/25465717082

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517315-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4j04w25mph6s2l0z37zkpmi63yzh169g-privatebin-2.0.4 \
  /nix/store/0am92l4hry6rvx664bf1ja9ajwphwa5r-vm-test-run-privatebin
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517315-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hl3pw9i7zryyy4z6rsndqbif60xx9cnx-privatebin-2.0.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517315-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/s81z68g35ss7xl9yvkmbw08y63p721p5-privatebin-2.0.4
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- privatebin
- privatebin.tests

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- privatebin

  :grey_question: 1 package not supported by the current system:

- privatebin.tests

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- privatebin

  :grey_question: 1 package not supported by the current system:

- privatebin.tests
