From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] chhoto-url: 6.2.12 -> 6.2.13
Date: Fri, 15 Aug 2025 09:49:59 +0000
Message-ID: <433949.c3191125696@nixpkgs.nixlore.dev>
In-Reply-To: <433949@nixpkgs.nixlore.dev>
References: <433949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433949#issuecomment-3191125696
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433949 -a chhoto-url.tests`
Commit: [`5dcee1dde895d8c598b365953245583d1720f608`](https://github.com/NixOS/nixpkgs/commit/5dcee1dde895d8c598b365953245583d1720f608) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5dcee1dde895d8c598b365953245583d1720f608..pull/433949/head))
Merge: [`c44822995f56ef89008968e30c76591aa90b7caf`](https://github.com/NixOS/nixpkgs/commit/c44822995f56ef89008968e30c76591aa90b7caf)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16987324933

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433949-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ln5zr1g8z9nw6pb1wxw5jrbsa637iicp-chhoto-url-6.2.13 \
  /nix/store/4ywxh6lhqskqn1xk0rp1nlbsjzlnal0a-vm-test-run-chhoto-url
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433949-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0r6zi85b3b7xkjia6a1439wv3f8w85h8-chhoto-url-6.2.13
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-433949-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/yjml0lvf0y4zpn4fq3f6j10jsbx26zfc-chhoto-url-6.2.13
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
