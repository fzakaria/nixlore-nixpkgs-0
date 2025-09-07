From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] zipline: 4.2.3 -> 4.3.0
Date: Sun, 07 Sep 2025 14:48:13 +0000
Message-ID: <440956.c3263826445@nixpkgs.nixlore.dev>
In-Reply-To: <440956@nixpkgs.nixlore.dev>
References: <440956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440956#issuecomment-3263826445
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 440956 -a zipline.tests`
Commit: [`bf449eb949b017b7702060dfd8f6c6a6ce4957e8`](https://github.com/NixOS/nixpkgs/commit/bf449eb949b017b7702060dfd8f6c6a6ce4957e8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bf449eb949b017b7702060dfd8f6c6a6ce4957e8..pull/440956/head))
Merge: [`eee80828b94d3f22b25e2ad5d7a7c2f0eb64874b`](https://github.com/NixOS/nixpkgs/commit/eee80828b94d3f22b25e2ad5d7a7c2f0eb64874b)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17529917698

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-440956-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fbwqhyqalgsmp8mwv6mmyw1ar5acahzp-zipline-4.3.0 \
  /nix/store/jyhg7v3x07nwvy9accg2yqnglk9mligj-vm-test-run-zipline
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-440956-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/692zpqn37x3yf2nbp2f8avi30mz2hinl-zipline-4.3.0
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

  :grey_question: 1 package not supported by the current system:

- zipline.tests.zipline

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
