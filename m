From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] radicle-httpd: 0.30.0 -> 0.31.0, enable structuredAttrs; radicle-explorer: 0-unstable-2026-10-29 -> 0-unstable-2026-11-09
Date: Mon, 09 Nov 2026 14:00:30 +0000
Message-ID: <585468.c6741902956@nixpkgs.nixlore.dev>
In-Reply-To: <585468@nixpkgs.nixlore.dev>
References: <585468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585468#issuecomment-6741902956
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`4164f19`](https://github.com/Defelo/nixpkgs-review-gha/commit/4164f19c8eda754657862f3788664852acfe7404))

Command: `nixpkgs-review pr 585468 --tests`
Commit: [`79bbd5294602898ba7fd7689eed3bc59550a3fa1`](https://github.com/NixOS/nixpkgs/commit/79bbd5294602898ba7fd7689eed3bc59550a3fa1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/79bbd5294602898ba7fd7689eed3bc59550a3fa1..pull/585468/head))
Merge: [`fa2770e8d2331261983cf80f444de5a405c88469`](https://github.com/NixOS/nixpkgs/commit/fa2770e8d2331261983cf80f444de5a405c88469)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/42629747413/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/abxjrv91ma6ng6gy0akz8hpl5b3vs1wq-vm-test-run-radicle \
  /nix/store/hcmr2rbrjlk1066l9i6rskarixrjhidp-radicle-explorer-0-unstable-2026-11-09 \
  /nix/store/gqi57s2l22sjdzl6sjis6qfz473c5nnb-radicle-httpd-0.31.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wcqgcrjajjyhjdbph69g72i2n9252ab8-radicle-explorer-0-unstable-2026-11-09 \
  /nix/store/7nkbqljppdivzyamvixbqrnchz3c22y1-radicle-httpd-0.31.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ygziqxyzvjaj3009m0gv4cpk2fkyi9cf-radicle-explorer-0-unstable-2026-11-09 \
  /nix/store/y8nwmwrci3kzl5hfaijwsm89hlnbs927-radicle-httpd-0.31.0
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- radicle-httpd.tests.radicle
:white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd
:grey_question: 1 package not supported on this runner:

- radicle-httpd.tests.radicle

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd
:grey_question: 1 package not supported on this runner:

- radicle-httpd.tests.radicle
