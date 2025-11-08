From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] anubis: 1.23.0 -> 1.23.1
Date: Sat, 08 Nov 2025 12:47:55 +0000
Message-ID: <459736.c3506518415@nixpkgs.nixlore.dev>
In-Reply-To: <459736@nixpkgs.nixlore.dev>
References: <459736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459736#issuecomment-3506518415
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 459736 -a anubis.tests`
Commit: [`7eb2051e9fff2fe30a31a37dbe2961eb74acca5c`](https://github.com/NixOS/nixpkgs/commit/7eb2051e9fff2fe30a31a37dbe2961eb74acca5c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7eb2051e9fff2fe30a31a37dbe2961eb74acca5c..pull/459736/head))
Merge: [`f3793a260afe202f16e373a4587614e2d70862d9`](https://github.com/NixOS/nixpkgs/commit/f3793a260afe202f16e373a4587614e2d70862d9)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19193100381

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-459736-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3vilgprbgydhzk7a7ygn1ga31v9095c6-anubis-1.23.1 \
  /nix/store/88xsflgpagmqjfjm557a95kbw2dzkirl-vm-test-run-anubis
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-459736-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yqgmc3hp72qrrcnfjqh6kb2310l761jc-anubis-1.23.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-459736-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rhjq7lrb4wyznd6gig18yl098w1bj2mz-anubis-1.23.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-459736-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/lfqzlk34kz00ipxh9x00f6kwvwas8bs1-anubis-1.23.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- anubis
- anubis.tests.anubis

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- anubis

  :grey_question: 1 package not supported by the current system:

- anubis.tests.anubis

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- anubis

  :grey_question: 1 package not supported by the current system:

- anubis.tests.anubis

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- anubis

  :grey_question: 1 package not supported by the current system:

- anubis.tests.anubis
