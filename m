From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] privatebin: 2.0.4 -> 2.0.5
Date: Sun, 12 Jul 2026 21:06:37 +0000
Message-ID: <541197.c4952775721@nixpkgs.nixlore.dev>
In-Reply-To: <541197@nixpkgs.nixlore.dev>
References: <541197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541197#issuecomment-4952775721
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`434cc06`](https://github.com/Defelo/nixpkgs-review-gha/commit/434cc06e968970fc5328cf1fe80bc2803cb6f8a2))

Command: `nixpkgs-review pr 541197 -a privatebin.tests`
Commit: [`d67fd7bdfd6793e4b6f5f807c6f4c1f3f9f624ba`](https://github.com/NixOS/nixpkgs/commit/d67fd7bdfd6793e4b6f5f807c6f4c1f3f9f624ba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d67fd7bdfd6793e4b6f5f807c6f4c1f3f9f624ba..pull/541197/head))
Merge: [`0c1038b1795e02fbfc8fd347bf1090c48f621844`](https://github.com/NixOS/nixpkgs/commit/0c1038b1795e02fbfc8fd347bf1090c48f621844)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/29208877993/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/11vmdkry4ypzmynnwb53f0bdxzr7b7pl-privatebin-2.0.5 \
  /nix/store/96gppbb9ryjka4gknf3w4g3ws3snbshl-vm-test-run-privatebin
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/p06c89ppn7ycb9wlax3y5q4qjxngb5fl-privatebin-2.0.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qixx6dynhk7zyimszgji68jz5wbb3r6c-privatebin-2.0.5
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
:grey_question: 1 package not supported on this runner:

- privatebin.tests

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- privatebin
:grey_question: 1 package not supported on this runner:

- privatebin.tests
