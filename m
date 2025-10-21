From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigsum: init at 0.11.2
Date: Tue, 21 Oct 2025 19:36:15 +0000
Message-ID: <454310.c3429180851@nixpkgs.nixlore.dev>
In-Reply-To: <454310@nixpkgs.nixlore.dev>
References: <454310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454310#issuecomment-3429180851
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454310`
Commit: [`401adf55dfc9ce41ad8366b93f348d1690f71e7f`](https://github.com/NixOS/nixpkgs/commit/401adf55dfc9ce41ad8366b93f348d1690f71e7f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/401adf55dfc9ce41ad8366b93f348d1690f71e7f..pull/454310/head))
Merge: [`741f9ea030538900ce2624aea90bbb0a551265db`](https://github.com/NixOS/nixpkgs/commit/741f9ea030538900ce2624aea90bbb0a551265db)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18695193100

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-454310-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/b0r97ijxyw17wv2h8iijdl4fy4grmyr0-sigsum-0.11.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-454310-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fljcd2sj0ld7pm95xnaxh3zrs0rgqd05-sigsum-0.11.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-454310-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/q9q0fqdrklnil08l4izj152gnlyikgji-sigsum-0.11.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-454310-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/cajxqaqdkllvk1s5710v8bmsk35p4f81-sigsum-0.11.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sigsum

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sigsum

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sigsum

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- sigsum
