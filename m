From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-hack: 0.6.39 -> 0.6.40
Date: Fri, 02 Jan 2026 22:53:55 +0000
Message-ID: <476396.c3706421319@nixpkgs.nixlore.dev>
In-Reply-To: <476396@nixpkgs.nixlore.dev>
References: <476396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476396#issuecomment-3706421319
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476396`
Commit: [`9f8473f7cc1bc0ee4e288dd19d18413614d514ac`](https://github.com/NixOS/nixpkgs/commit/9f8473f7cc1bc0ee4e288dd19d18413614d514ac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9f8473f7cc1bc0ee4e288dd19d18413614d514ac..pull/476396/head))
Merge: [`d8fd53d717aba15b904a21d43462231e9cb3892a`](https://github.com/NixOS/nixpkgs/commit/d8fd53d717aba15b904a21d43462231e9cb3892a)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20668194493

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476396-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/v7v7wkmbb5zf7x74qmd6njwy2s2zww47-cargo-hack-0.6.40
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476396-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/23qinr6hfqi8ksvg8n0zbyszfvxf0bv5-cargo-hack-0.6.40
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-476396-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vwby4v6xvgynvw9q852ljmzbhh235kaw-cargo-hack-0.6.40
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cargo-hack

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cargo-hack

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- cargo-hack
