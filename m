From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] chhoto-url: 6.2.13 -> 6.3.0
Date: Mon, 01 Sep 2025 10:11:59 +0000
Message-ID: <439127.c3241756665@nixpkgs.nixlore.dev>
In-Reply-To: <439127@nixpkgs.nixlore.dev>
References: <439127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439127#issuecomment-3241756665
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 439127 -a chhoto-url.tests`
Commit: [`f7765deb89191e742301d157d496b02f4b07f62c`](https://github.com/NixOS/nixpkgs/commit/f7765deb89191e742301d157d496b02f4b07f62c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f7765deb89191e742301d157d496b02f4b07f62c..pull/439127/head))
Merge: [`93ea9aa8c923087be8eb90e7c2b0b0d68edfca1c`](https://github.com/NixOS/nixpkgs/commit/93ea9aa8c923087be8eb90e7c2b0b0d68edfca1c)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17374061540

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-439127-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/smvwvg4hfcqd6jw73r90ccimv9mrw7ib-chhoto-url-6.3.0 \
  /nix/store/bibcqqs0rvb2vfd16ddznmdl6a1l0zqx-vm-test-run-chhoto-url
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-439127-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2c1n1i1ak96czbarnh6qlzlnvm8vckp2-chhoto-url-6.3.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-439127-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/knv3b7kxpqy39lii86p81xpb3ny1s4bf-chhoto-url-6.3.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-439127-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/96yg493d724lqvq1c5a80wwfq075g8gm-chhoto-url-6.3.0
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

  :grey_question: 1 package not supported by the current system:

- chhoto-url.tests.chhoto-url

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chhoto-url

  :grey_question: 1 package not supported by the current system:

- chhoto-url.tests.chhoto-url

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chhoto-url

  :grey_question: 1 package not supported by the current system:

- chhoto-url.tests.chhoto-url
