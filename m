From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] chhoto-url: 7.4.1 -> 7.4.10
Date: Sat, 11 Jul 2026 10:24:08 +0000
Message-ID: <540699.c4944909789@nixpkgs.nixlore.dev>
In-Reply-To: <540699@nixpkgs.nixlore.dev>
References: <540699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540699#issuecomment-4944909789
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`434cc06`](https://github.com/Defelo/nixpkgs-review-gha/commit/434cc06e968970fc5328cf1fe80bc2803cb6f8a2))

Command: `nixpkgs-review pr 540699 -a chhoto-url.tests`
Commit: [`5d9a1a757788f223a15cbdbd25769de0ab1cc495`](https://github.com/NixOS/nixpkgs/commit/5d9a1a757788f223a15cbdbd25769de0ab1cc495) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5d9a1a757788f223a15cbdbd25769de0ab1cc495..pull/540699/head))
Merge: [`39157af6202358a3a3fd008bbfeede3c09f80f45`](https://github.com/NixOS/nixpkgs/commit/39157af6202358a3a3fd008bbfeede3c09f80f45)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/29149015949/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/q8xhiq32c86mmmhqxi1g14blym5cbdhd-chhoto-url-7.4.10 \
  /nix/store/d21chys4cblkn4nhkwydcbpi6apgjxln-vm-test-run-chhoto-url
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3k551d8cgkdxcmh8r26vpppyh70bmgn8-chhoto-url-7.4.10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/s2zpk3q5960m1ds5i4i352vdn6vzb8sy-chhoto-url-7.4.10
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- chhoto-url
- chhoto-url.tests.chhoto-url

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- chhoto-url
:grey_question: 1 package not supported on this runner:

- chhoto-url.tests.chhoto-url

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- chhoto-url
:grey_question: 1 package not supported on this runner:

- chhoto-url.tests.chhoto-url
