From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olivetin: 2025.11.11 -> 2025.11.25
Date: Tue, 25 Nov 2025 18:00:57 +0000
Message-ID: <464990.c3576863341@nixpkgs.nixlore.dev>
In-Reply-To: <464990@nixpkgs.nixlore.dev>
References: <464990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464990#issuecomment-3576863341
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464990 -a olivetin.tests`
Commit: [`d9cd6390fe15f45b31ff494f4b2d6787348235f7`](https://github.com/NixOS/nixpkgs/commit/d9cd6390fe15f45b31ff494f4b2d6787348235f7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d9cd6390fe15f45b31ff494f4b2d6787348235f7..pull/464990/head))
Merge: [`447208e1420cb454ae89011a52ac0a3702fa8da0`](https://github.com/NixOS/nixpkgs/commit/447208e1420cb454ae89011a52ac0a3702fa8da0)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19678156212

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464990-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wrasjdbnsx03lffaq077cjwlxksv1n19-olivetin-2025.11.25 \
  /nix/store/250zfpacb4la9zacknzrxwvmbj3zm6vc-vm-test-run-olivetin
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464990-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bgvin5pyn6kqgnihpdb07aymn8l3havc-olivetin-2025.11.25
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464990-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7l2bvm1zngdb6dx5hmqb442hvsljh0an-olivetin-2025.11.25
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464990-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0gdpfh2z8qyws73lpq1pz9jhf9vx3k8v-olivetin-2025.11.25
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- olivetin
- olivetin.tests.olivetin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- olivetin

  :grey_question: 1 package not supported by the current system:

- olivetin.tests.olivetin

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- olivetin

  :grey_question: 1 package not supported by the current system:

- olivetin.tests.olivetin

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- olivetin

  :grey_question: 1 package not supported by the current system:

- olivetin.tests.olivetin
