From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] privatebin: 2.0.3 -> 2.0.4
Date: Wed, 06 May 2026 23:14:56 +0000
Message-ID: <517469.c4392892824@nixpkgs.nixlore.dev>
In-Reply-To: <517469@nixpkgs.nixlore.dev>
References: <517469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517469#issuecomment-4392892824
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517469 -a privatebin.tests`
Commit: [`9382e44632916d70ff2c07bafb7f43cf3238465f`](https://github.com/NixOS/nixpkgs/commit/9382e44632916d70ff2c07bafb7f43cf3238465f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9382e44632916d70ff2c07bafb7f43cf3238465f..pull/517469/head))
Merge: [`be37db8326a7b090ae8616402619272c8a985793`](https://github.com/NixOS/nixpkgs/commit/be37db8326a7b090ae8616402619272c8a985793)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/25466196523

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517469-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5l7lp3151yqlghmpr2ll8zmh4f8wx8rk-privatebin-2.0.4 \
  /nix/store/xljr5mcg72wj0bbpg6aiq4limbcyk98h-vm-test-run-privatebin
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517469-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3f4jw49xjj2r4ia693qksjip9bhlcl72-privatebin-2.0.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517469-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jh6521wpzgybbvnslyszzqb1ilknxib8-privatebin-2.0.4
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
