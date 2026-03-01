From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] radicle-tui: 0.6.0 -> 0.7.0, fix tests
Date: Sun, 01 Mar 2026 19:23:02 +0000
Message-ID: <495583.c3980829893@nixpkgs.nixlore.dev>
In-Reply-To: <495583@nixpkgs.nixlore.dev>
References: <495583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495583#issuecomment-3980829893
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495583`
Commit: [`bdef5c4f65a240409ae6d9861bb8dd3004251bd7`](https://github.com/NixOS/nixpkgs/commit/bdef5c4f65a240409ae6d9861bb8dd3004251bd7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bdef5c4f65a240409ae6d9861bb8dd3004251bd7..pull/495583/head))
Merge: [`6c5f8f6879098934a0cad5bdfd38df3c5f521e7c`](https://github.com/NixOS/nixpkgs/commit/6c5f8f6879098934a0cad5bdfd38df3c5f521e7c)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/22550526474

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-495583-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/27gcwg5w7fk92dgjxai3xr1xyxjywwkj-radicle-tui-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-495583-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5bzmnpn0zgfid14q2d8bkqk64g8fwvp6-radicle-tui-0.7.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-495583-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7sbrgwggj0vbs2vvlf6pl4cl2wgmdsz2-radicle-tui-0.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- radicle-tui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- radicle-tui

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- radicle-tui
