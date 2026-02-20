From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-node-unstable: init at 1.7.0-rc.1
Date: Fri, 20 Feb 2026 13:37:59 +0000
Message-ID: <492290.c3934713625@nixpkgs.nixlore.dev>
In-Reply-To: <492290@nixpkgs.nixlore.dev>
References: <492290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492290#issuecomment-3934713625
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 492290 -a radicle-node-unstable.tests`
Commit: [`cbbdde027f7947d63202df13d6ee1ebb7f7b2e97`](https://github.com/NixOS/nixpkgs/commit/cbbdde027f7947d63202df13d6ee1ebb7f7b2e97) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cbbdde027f7947d63202df13d6ee1ebb7f7b2e97..pull/492290/head))
Merge: [`fba7ad5c1bce7062d80a32d6bf789ffd0dd8ce71`](https://github.com/NixOS/nixpkgs/commit/fba7ad5c1bce7062d80a32d6bf789ffd0dd8ce71)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/22225635351

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-492290-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vjdxz1wk8vcl3fzsb38c637zdfhha2c8-radicle-node-1.7.0-rc.1 \
  /nix/store/80vxv957wvsn3ra64zsh6vqpw97i981p-radicle-node-basic-test \
  /nix/store/k53z9xn4jrx93brhbglzhjwpziqsdzbs-vm-test-run-radicle
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-492290-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mdpqs4b0mqmhw4rvhvl47qkjmlzjw29s-radicle-node-1.7.0-rc.1 \
  /nix/store/3pkqsc0fkv155syi2v6fq60xy2w9ap47-radicle-node-basic-test
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- radicle-node-unstable
- radicle-node-unstable.tests.basic
- radicle-node-unstable.tests.nixos-run

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- radicle-node-unstable
- radicle-node-unstable.tests.basic

  :grey_question: 1 package not supported by the current system:

- radicle-node-unstable.tests.nixos-run
