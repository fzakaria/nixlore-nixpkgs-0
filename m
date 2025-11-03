From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigsum: 0.11.2 -> 0.12.0
Date: Mon, 03 Nov 2025 19:16:10 +0000
Message-ID: <458198.c3482110252@nixpkgs.nixlore.dev>
In-Reply-To: <458198@nixpkgs.nixlore.dev>
References: <458198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458198#issuecomment-3482110252
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458198`
Commit: [`5fc8325608cb6972236d514066d5978f18f7bbaf`](https://github.com/NixOS/nixpkgs/commit/5fc8325608cb6972236d514066d5978f18f7bbaf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5fc8325608cb6972236d514066d5978f18f7bbaf..pull/458198/head))
Merge: [`50673b065f9e5f5460c942b0596abafee6ce437c`](https://github.com/NixOS/nixpkgs/commit/50673b065f9e5f5460c942b0596abafee6ce437c)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19046173340

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458198-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mlyjvm1w108fxrhjyn9sijqkwz4icr3z-sigsum-0.12.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458198-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3gbv2adsk620mwmby51plxs07v9ydd9f-sigsum-0.12.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-458198-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jjgl0xyd8bafm6jzg5dy8j8jwgcl1s4a-sigsum-0.12.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-458198-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dwdd5n2ydiidl0w23dsgjkiypcggl5r3-sigsum-0.12.0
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
