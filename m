From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] olivetin-3k: 3000.11.3 -> 3000.12.0
Date: Thu, 21 May 2026 10:58:40 +0000
Message-ID: <522613.c4507483147@nixpkgs.nixlore.dev>
In-Reply-To: <522613@nixpkgs.nixlore.dev>
References: <522613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522613#issuecomment-4507483147
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#522613](https://github.com/NixOS/nixpkgs/pull/522613)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522613 -a olivetin-3k.tests`
Commit: [`72f674aedeedbcac27f72cdbbdf8dce3c1498a15`](https://github.com/NixOS/nixpkgs/commit/72f674aedeedbcac27f72cdbbdf8dce3c1498a15) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/72f674aedeedbcac27f72cdbbdf8dce3c1498a15..pull/522613/head))
Merge: [`d3703454d0ef3eae834bf5b9d13b2a6b94000f24`](https://github.com/NixOS/nixpkgs/commit/d3703454d0ef3eae834bf5b9d13b2a6b94000f24)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/26221233525

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522613-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6ha66k7lbl69zwp4ai3amdz6x6x120i4-olivetin-3000.12.0 \
  /nix/store/rmdw4p42hkr51pp94i5gg3kvk1bapgxp-vm-test-run-olivetin
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-522613-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1wb3mzqbibmn1lqnkbr4jzw6fys4wgqc-olivetin-3000.12.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-522613-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2cymx0n8v6s521hwjlv2c6yb3y2n1pa7-olivetin-3000.12.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- olivetin-3k
- olivetin-3k.tests.olivetin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- olivetin-3k

  :grey_question: 1 package not supported by the current system:

- olivetin-3k.tests.olivetin

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- olivetin-3k

  :grey_question: 1 package not supported by the current system:

- olivetin-3k.tests.olivetin
