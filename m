From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chhoto-url: Enable git LFS for pulling the images
Date: Tue, 16 Jun 2026 12:10:32 +0000
Message-ID: <531849.c4718577326@nixpkgs.nixlore.dev>
In-Reply-To: <531849@nixpkgs.nixlore.dev>
References: <531849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531849#issuecomment-4718577326
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b54ed01`](https://github.com/Defelo/nixpkgs-review-gha/commit/b54ed0152b7f6457630cfaa4e6a1e7502e16622f))

Command: `nixpkgs-review pr 531849 -a chhoto-url.tests`
Commit: [`e9fd13d9588532fcc9b74a0d32702df7470acea3`](https://github.com/NixOS/nixpkgs/commit/e9fd13d9588532fcc9b74a0d32702df7470acea3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e9fd13d9588532fcc9b74a0d32702df7470acea3..pull/531849/head))
Merge: [`bcc700d5d533f1c3e0ea96382d4a7e320c99db54`](https://github.com/NixOS/nixpkgs/commit/bcc700d5d533f1c3e0ea96382d4a7e320c99db54)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/27616037957/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9smyiks5qdlbh7nln69y1ffsfpp5mszb-chhoto-url-7.2.1 \
  /nix/store/mvkmfk9x0hvcrlp2w84sh87kd4hlwgb9-vm-test-run-chhoto-url
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wks02xjmwvcgd40f9pjz1xlq8c8nqib5-chhoto-url-7.2.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pkjnr6nhh01qhzhd3jbr1gppj8lhkbpl-chhoto-url-7.2.1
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
