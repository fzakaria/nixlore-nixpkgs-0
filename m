From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zipline: 4.6.3 -> 4.6.4
Date: Wed, 08 Jul 2026 10:24:43 +0000
Message-ID: <539206.c4913817261@nixpkgs.nixlore.dev>
In-Reply-To: <539206@nixpkgs.nixlore.dev>
References: <539206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539206#issuecomment-4913817261
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`434cc06`](https://github.com/Defelo/nixpkgs-review-gha/commit/434cc06e968970fc5328cf1fe80bc2803cb6f8a2))

Command: `nixpkgs-review pr 539206 -a zipline.tests`
Commit: [`7d125d4946a635860e610ef41f6859d14c83eabd`](https://github.com/NixOS/nixpkgs/commit/7d125d4946a635860e610ef41f6859d14c83eabd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7d125d4946a635860e610ef41f6859d14c83eabd..pull/539206/head))
Merge: [`3fc55fb73efab4b63165f021ff8bebce11780f68`](https://github.com/NixOS/nixpkgs/commit/3fc55fb73efab4b63165f021ff8bebce11780f68)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/28935184252/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3nd64dbpv99q6rz5k5zj33qi7q57sns0-vm-test-run-zipline \
  /nix/store/1ayad90mlf2liqml1866phgv9v4gphql-zipline-4.6.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qmk5qgypv2csp82z96g7mqgdslv2ih9x-zipline-4.6.4
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- zipline
- zipline.tests.zipline

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- zipline
:grey_question: 1 package not supported on this runner:

- zipline.tests.zipline
