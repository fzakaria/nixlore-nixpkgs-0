From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cargo-hack: modernize, adopt
Date: Tue, 04 Nov 2025 14:37:57 +0000
Message-ID: <458483.c3486323600@nixpkgs.nixlore.dev>
In-Reply-To: <458483@nixpkgs.nixlore.dev>
References: <458483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458483#issuecomment-3486323600
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458483`
Commit: [`197bffa8b82a562ddb916c7f933baf2bb71bd752`](https://github.com/NixOS/nixpkgs/commit/197bffa8b82a562ddb916c7f933baf2bb71bd752) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/197bffa8b82a562ddb916c7f933baf2bb71bd752..pull/458483/head))
Merge: [`3d8ac6aa04f7d754cc477dbc0e3f5f8de29b4bbe`](https://github.com/NixOS/nixpkgs/commit/3d8ac6aa04f7d754cc477dbc0e3f5f8de29b4bbe)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19071860468

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458483-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5xx8h70yyxz7p9398ia3f17ykjac8vrs-cargo-hack-0.6.39
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458483-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/z68k8hcqw0lih8qakkvp23gam4gawizk-cargo-hack-0.6.39
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-458483-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mma1qgx1wy5gaz5sk81yqz5g2sgpbalc-cargo-hack-0.6.39
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-458483-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/16ybx4ff8gpp9yzsq8q9q4rj70snc6r2-cargo-hack-0.6.39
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
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cargo-hack

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cargo-hack
