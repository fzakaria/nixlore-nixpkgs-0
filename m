From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: init at 18.1.17
Date: Sat, 22 Aug 2026 20:10:26 +0000
Message-ID: <552262.c5382366817@nixpkgs.nixlore.dev>
In-Reply-To: <552262@nixpkgs.nixlore.dev>
References: <552262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552262#issuecomment-5382366817
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0ab82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0ab82d778a1d560a28162740e63d23dad3e546c))

Command: `nixpkgs-review pr 552262`
Commit: [`21f3557e57b01a4290e6bcfb2dbd4ed90a1d96cc`](https://github.com/NixOS/nixpkgs/commit/21f3557e57b01a4290e6bcfb2dbd4ed90a1d96cc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/21f3557e57b01a4290e6bcfb2dbd4ed90a1d96cc..pull/552262/head))
Merge: [`c8d4805b4ceea1f7f01cf0e1bc4394abc0e3e0be`](https://github.com/NixOS/nixpkgs/commit/c8d4805b4ceea1f7f01cf0e1bc4394abc0e3e0be)

Logs: https://github.com/bachp/nixpkgs-review-gha/actions/runs/32594701837/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/qb98cx570c045jbhsgkyi3v09338mlym-oh-my-pi-17.3.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- oh-my-pi

---
### `aarch64-linux`

  :x: 1 package failed to build:

- oh-my-pi

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- oh-my-pi
