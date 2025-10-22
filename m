From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chhoto-url: 6.3.2 -> 6.4.0
Date: Wed, 22 Oct 2025 22:41:48 +0000
Message-ID: <454696.c3434433383@nixpkgs.nixlore.dev>
In-Reply-To: <454696@nixpkgs.nixlore.dev>
References: <454696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454696#issuecomment-3434433383
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454696 -a chhoto-url.tests`
Commit: [`18084c88a903b25ccab6bfc3d550189765c1e133`](https://github.com/NixOS/nixpkgs/commit/18084c88a903b25ccab6bfc3d550189765c1e133) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/18084c88a903b25ccab6bfc3d550189765c1e133..pull/454696/head))
Merge: [`1a8ccab0ce61eb7d4ee6f2aa718b068cdeab2a8a`](https://github.com/NixOS/nixpkgs/commit/1a8ccab0ce61eb7d4ee6f2aa718b068cdeab2a8a)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18731531528

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-454696-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/l2jlhxyi8ydrc412vqfm81xbnlj84qwf-chhoto-url-6.4.0 \
  /nix/store/na9ha285pr4xzv5rf5cgkchkdwz2njq9-vm-test-run-chhoto-url
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-454696-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/iqp51s7bnx9gbc0888y3k4cv17k72v49-chhoto-url-6.4.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-454696-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8vvjny7hcll5aw16zjikqn70vcahnxw2-chhoto-url-6.4.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-454696-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wa73s7pfm2bfxkkixl13b9imfraagwc1-chhoto-url-6.4.0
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
