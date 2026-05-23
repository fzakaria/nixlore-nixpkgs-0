From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] sharkey: 2025.4.6 -> 2025.4.7
Date: Sat, 23 May 2026 10:28:48 +0000
Message-ID: <523232.c4525058401@nixpkgs.nixlore.dev>
In-Reply-To: <523232@nixpkgs.nixlore.dev>
References: <523232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523232#issuecomment-4525058401
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523232`
Commit: [`8002f528f3a005b7c3736cc1ee1833680f3136b4`](https://github.com/NixOS/nixpkgs/commit/8002f528f3a005b7c3736cc1ee1833680f3136b4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8002f528f3a005b7c3736cc1ee1833680f3136b4..pull/523232/head))
Merge: [`bc50b50df57e1a5353a64409949e21bd1b0ff6ed`](https://github.com/NixOS/nixpkgs/commit/bc50b50df57e1a5353a64409949e21bd1b0ff6ed)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/26328826058

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523232-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/85nh2r237jscpvc4qj45yn3fr0j1rbk8-sharkey-2025.4.7
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523232-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5ry14siw1bnaaj38vygymnrxkwmxdyfj-sharkey-2025.4.7
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sharkey

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- sharkey

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package still failing to build (also failed on release-25.11):

- sharkey
