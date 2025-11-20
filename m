From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sentry-cli: 2.58.0 -> 2.58.2, enable tests, modernize
Date: Thu, 20 Nov 2025 18:26:58 +0000
Message-ID: <463522.c3559456520@nixpkgs.nixlore.dev>
In-Reply-To: <463522@nixpkgs.nixlore.dev>
References: <463522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463522#issuecomment-3559456520
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463522`
Commit: [`5cbc51fd0fa46a3f95d857b60ecbcbd505329008`](https://github.com/NixOS/nixpkgs/commit/5cbc51fd0fa46a3f95d857b60ecbcbd505329008) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5cbc51fd0fa46a3f95d857b60ecbcbd505329008..pull/463522/head))
Merge: [`da34c1bca9b9ee9c906bf42cd0ed918bd0af0b9b`](https://github.com/NixOS/nixpkgs/commit/da34c1bca9b9ee9c906bf42cd0ed918bd0af0b9b)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19546268880

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463522-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/53d4m6p2482gsixiy8m3qxp0h43m6h40-sentry-cli-2.58.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-463522-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gsq5hl1ykis0x8lgrk2ykl1rwj4b6mvd-sentry-cli-2.58.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463522-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/08kywlxhjjfrg8rxn0yyn7d3fla0rmrs-sentry-cli-2.58.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-463522-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2pbmharp0s8qc7ipfb9rzbj63346p7a0-sentry-cli-2.58.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sentry-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sentry-cli

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- sentry-cli

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- sentry-cli
