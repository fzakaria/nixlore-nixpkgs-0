From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olivetin: 2025.7.29 -> 2025.10.24
Date: Sun, 26 Oct 2025 23:34:23 +0000
Message-ID: <456033.c3449014157@nixpkgs.nixlore.dev>
In-Reply-To: <456033@nixpkgs.nixlore.dev>
References: <456033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456033#issuecomment-3449014157
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456033 -a olivetin.tests`
Commit: [`3a7f0d28b007bb374c485cc990a96f6ab1575946`](https://github.com/NixOS/nixpkgs/commit/3a7f0d28b007bb374c485cc990a96f6ab1575946) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3a7f0d28b007bb374c485cc990a96f6ab1575946..pull/456033/head))
Merge: [`6b44cfee582b4252156a5ca70f24040c11b017b5`](https://github.com/NixOS/nixpkgs/commit/6b44cfee582b4252156a5ca70f24040c11b017b5)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18825175088

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456033-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/r9i9ipk8281ldp3d8a5rpfkrfynymp1p-olivetin-2025.10.24 \
  /nix/store/47slrnxjz6952qik78nqpq9q09fadq34-vm-test-run-olivetin
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456033-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4jp2yc8my21a7p2g3l1yhwlyn0ljr609-olivetin-2025.10.24
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456033-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/b9aaw8bwihklvi7zvj9dal0kcbxpadf4-olivetin-2025.10.24
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456033-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pa0aq1j8cjjsq66w0sv8qa95s7qc8h0c-olivetin-2025.10.24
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
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- olivetin

  :grey_question: 1 package not supported by the current system:

- olivetin.tests.olivetin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- olivetin

  :grey_question: 1 package not supported by the current system:

- olivetin.tests.olivetin
