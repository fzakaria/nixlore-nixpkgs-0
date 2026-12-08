From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] artalk: 2.10.1 -> 2.10.1-unstable-2026-12-07
Date: Tue, 08 Dec 2026 16:10:22 +0000
Message-ID: <597334.c7522993202@nixpkgs.nixlore.dev>
In-Reply-To: <597334@nixpkgs.nixlore.dev>
References: <597334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597334#issuecomment-7522993202
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 597334`
Commit: [`89bcb6d9d3ad21082aaa50be21a554322aab6d93`](https://github.com/NixOS/nixpkgs/commit/89bcb6d9d3ad21082aaa50be21a554322aab6d93) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/89bcb6d9d3ad21082aaa50be21a554322aab6d93..pull/597334/head))
Merge: [`64a77c95a39d7f91c1aac173f0853fea85988bca`](https://github.com/NixOS/nixpkgs/commit/64a77c95a39d7f91c1aac173f0853fea85988bca)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/48094675284/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/wmyg4gcqvd47ri81ghigzv9cxcp373yf-artalk-2.10.1-unstable-2026-12-07
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/b505bxns7z6gjk85qmn353fq0vws4gak-artalk-2.10.1-unstable-2026-12-07
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- artalk

---
### `aarch64-linux`
:x: 1 package failed to build:

- artalk

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- artalk
