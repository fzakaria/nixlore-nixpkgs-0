From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jsonschema-cli: don't use pname in src and switch to finalAttrs
Date: Tue, 05 Aug 2025 12:06:57 +0000
Message-ID: <430674.c3154946393@nixpkgs.nixlore.dev>
In-Reply-To: <430674@nixpkgs.nixlore.dev>
References: <430674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430674#issuecomment-3154946393
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 430674`
Commit: [`76c385af8d0acc6a798328cceb9aa6c2ee4807da`](https://github.com/NixOS/nixpkgs/commit/76c385af8d0acc6a798328cceb9aa6c2ee4807da) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/76c385af8d0acc6a798328cceb9aa6c2ee4807da..pull/430674/head))
Merge: [`50d61f15c6eb09f8d5ce8cc90f6286da49c87d39`](https://github.com/NixOS/nixpkgs/commit/50d61f15c6eb09f8d5ce8cc90f6286da49c87d39)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16749286035

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-430674-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ll0gz3fglnh7z97p0jqkkr886c4j2pnn-jsonschema-cli-0.32.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-430674-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mq7xi5l6psrwms0df8ch5fgq523dv0j2-jsonschema-cli-0.32.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-430674-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gqwirmfjyz9mv439ab5fj2234drjckcl-jsonschema-cli-0.32.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jsonschema-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jsonschema-cli

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jsonschema-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jsonschema-cli
