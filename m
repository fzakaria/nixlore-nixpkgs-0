From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigsum: fix build
Date: Mon, 13 Apr 2026 23:32:56 +0000
Message-ID: <509768.c4240271834@nixpkgs.nixlore.dev>
In-Reply-To: <509768@nixpkgs.nixlore.dev>
References: <509768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509768#issuecomment-4240271834
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509768`
Commit: [`b1f2768ca17c2c651dc5a2dc4eb81cbbfc471641`](https://github.com/NixOS/nixpkgs/commit/b1f2768ca17c2c651dc5a2dc4eb81cbbfc471641) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b1f2768ca17c2c651dc5a2dc4eb81cbbfc471641..pull/509768/head))
Merge: [`50ffe0967c3719c76905fd2f05062379f7f3fe1f`](https://github.com/NixOS/nixpkgs/commit/50ffe0967c3719c76905fd2f05062379f7f3fe1f)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/24372186159

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509768-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8dah3g92l8dr4llfawl8h952ww8fawj3-sigsum-0.14.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509768-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/w4znvqlg096rvfrjaxp2apb6vpbabyca-sigsum-0.14.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-509768-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/f9v30skylrn5r83ycb0lmf3ac4hacxrx-sigsum-0.14.0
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
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- sigsum
