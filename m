From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corepack: 0.35.0 -> 0.36.0
Date: Fri, 28 Aug 2026 18:39:36 +0000
Message-ID: <557413.c5456361954@nixpkgs.nixlore.dev>
In-Reply-To: <557413@nixpkgs.nixlore.dev>
References: <557413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557413#issuecomment-5456361954
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Posting here because the other PR has 50+ reviewers.

I rebased #555729 and I can confirm it seems to be working fine when built with Yarn 4.18.0

:white_check_mark: nixpkgs-review result for #555729
Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 555729 -p corepack`
Commit: [`98a1c718f12a567d0bdf644d2ae6820dee78ce4a`](https://github.com/NixOS/nixpkgs/commit/98a1c718f12a567d0bdf644d2ae6820dee78ce4a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/98a1c718f12a567d0bdf644d2ae6820dee78ce4a..pull/555729/head))
Merge: [`b99907a0aa85994c3b83d6cca5948648c76ae1cc`](https://github.com/NixOS/nixpkgs/commit/b99907a0aa85994c3b83d6cca5948648c76ae1cc)

Logs: https://github.com/DimitarNestorov/nixpkgs-review-gha/actions/runs/33199043351/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/irca025hrwfsckwzr56hsfcj0gqlyrap-corepack-0.36.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/g0ymlkbb7cj7qm9hz9fg5xai6vagcmbv-corepack-0.36.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://dimitar.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    dimitar.cachix.org-1:y+vnGLwTFoGipOScJFDZZxA1F+dvx45Gz6mTx8m1eEk=
  ' \
  /nix/store/3wi6m07kvdga6gkh2h8hrv39x697d3rb-corepack-0.36.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- corepack

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- corepack

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- corepack

https://github.com/user-attachments/assets/a0e07791-52a7-4841-8f35-7c41ff9cacc9
