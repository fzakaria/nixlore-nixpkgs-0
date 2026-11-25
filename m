From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] olivetin-3k: 3000.21.0 -> 3000.22.0
Date: Wed, 25 Nov 2026 07:46:35 +0000
Message-ID: <592873.c7156239173@nixpkgs.nixlore.dev>
In-Reply-To: <592873@nixpkgs.nixlore.dev>
References: <592873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592873#issuecomment-7156239173
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8acb5d7`](https://github.com/Defelo/nixpkgs-review-gha/commit/8acb5d7333171c56870e27ef5bbd1323c5b8b396))

Command: `nixpkgs-review pr 592873 --tests`
Commit: [`4e31a641900134d21da83c8d6f2ed1f70ab4eb37`](https://github.com/NixOS/nixpkgs/commit/4e31a641900134d21da83c8d6f2ed1f70ab4eb37) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4e31a641900134d21da83c8d6f2ed1f70ab4eb37..pull/592873/head))
Merge: [`3cf242130e53182e80fdbe5001c7283a574697d0`](https://github.com/NixOS/nixpkgs/commit/3cf242130e53182e80fdbe5001c7283a574697d0)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/45569631400/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ffrzb16wlyxaw60aw7lpkx8a01w6dmqb-olivetin-3000.22.0 \
  /nix/store/bg0jyvn1jw90piqrycmbwmz8d258vgja-vm-test-run-olivetin
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/98k9gipyqnasb86qr13vb745faa7slig-olivetin-3000.22.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/spfpikyqcaw8gr0nqrz1b8jd9q4fdkma-olivetin-3000.22.0
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- olivetin-3k.tests.olivetin
:white_check_mark: 1 package built:

- olivetin-3k

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- olivetin-3k
:grey_question: 1 package not supported on this runner:

- olivetin-3k.tests.olivetin

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- olivetin-3k
:grey_question: 1 package not supported on this runner:

- olivetin-3k.tests.olivetin
