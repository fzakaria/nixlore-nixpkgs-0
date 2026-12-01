From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age: 1.3.2 -> 1.4.0
Date: Tue, 01 Dec 2026 14:40:24 +0000
Message-ID: <596128.c7314639535@nixpkgs.nixlore.dev>
In-Reply-To: <596128@nixpkgs.nixlore.dev>
References: <596128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596128#issuecomment-7314639535
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8acb5d7`](https://github.com/Defelo/nixpkgs-review-gha/commit/8acb5d7333171c56870e27ef5bbd1323c5b8b396))

Command: `nixpkgs-review pr 596128 --tests`
Commit: [`47b23d3f60fe8b082142852e709432ec93f0321e`](https://github.com/NixOS/nixpkgs/commit/47b23d3f60fe8b082142852e709432ec93f0321e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/47b23d3f60fe8b082142852e709432ec93f0321e..pull/596128/head))
Merge: [`4e4b485eb64a8d45e46301dbe1ea3167fd69360a`](https://github.com/NixOS/nixpkgs/commit/4e4b485eb64a8d45e46301dbe1ea3167fd69360a)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/46668362150/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6w0xx1dqkycs0k4x91da2yrdlgnxk3hy-passage-1.7.4a2 \
  /nix/store/a5jxic1jgj1igawi298izmzp9sxvpwdr-age-1.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/01fbdvdgzg7bybdyjphgp6da8vdwxjjx-passage-1.7.4a2 \
  /nix/store/2vg2qyghfrpqznyy86q68ajy4c2slc05-age-1.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6ywg71w1i5jbx4az5p9xmacvakgfa77f-age-1.4.0 \
  /nix/store/hjcjfqhli92kx5asizx8p4cy6n3fgbk4-passage-1.7.4a2
```
---
### `x86_64-linux`
:x: 3 packages failed to build:

- age-plugin-tpm
- age-plugin-tpm.tests.encrypt
- age-plugin-tpm.tests.decrypt
:white_check_mark: 2 packages built:

- age
- passage

---
### `aarch64-linux`
:x: 2 packages failed to build:

- age-plugin-tpm
- age-plugin-tpm.tests.encrypt
:white_check_mark: 2 packages built:

- age
- passage
:grey_question: 1 package not supported on this runner:

- age-plugin-tpm.tests.decrypt

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- age-plugin-tpm
- age-plugin-tpm.tests.encrypt
:white_check_mark: 2 packages built:

- age
- passage
:grey_question: 1 package not supported on this runner:

- age-plugin-tpm.tests.decrypt
