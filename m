From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.11] radicle-explorer: refactor
Date: Fri, 15 May 2026 20:27:22 +0000
Message-ID: <520611.c4463302121@nixpkgs.nixlore.dev>
In-Reply-To: <520611@nixpkgs.nixlore.dev>
References: <520611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520611#issuecomment-4463302121
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520611`
Commit: [`4cf8a9063cbcd677a7791bfdeda7fd04f23bc1e3`](https://github.com/NixOS/nixpkgs/commit/4cf8a9063cbcd677a7791bfdeda7fd04f23bc1e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4cf8a9063cbcd677a7791bfdeda7fd04f23bc1e3..pull/520611/head))
Merge: [`4aef850908a7c38a7089c6fb7c370ba27d294d69`](https://github.com/NixOS/nixpkgs/commit/4aef850908a7c38a7089c6fb7c370ba27d294d69)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/25937892310

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520611-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hc9qqnh0rg7wmxkc0qs9wswjsh5qxk65-radicle-explorer-0.25.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520611-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jyl05gd2wsbcrzry8iah79b0ydxdrv93-radicle-explorer-0.25.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520611-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0lp5a62ffsj39ra8w056frqb45hwqhvm-radicle-explorer-0.25.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- radicle-explorer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- radicle-explorer

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- radicle-explorer
