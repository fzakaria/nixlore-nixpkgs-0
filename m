From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uutils-diffutils: 0.4.2 -> 0.5.0, add installCheckPhase, fix `meta.changelog`
Date: Sat, 03 Jan 2026 14:21:01 +0000
Message-ID: <476602.c3707085956@nixpkgs.nixlore.dev>
In-Reply-To: <476602@nixpkgs.nixlore.dev>
References: <476602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476602#issuecomment-3707085956
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476602`
Commit: [`b87358b0a2d8f904eb2798534d8797c48ded7e35`](https://github.com/NixOS/nixpkgs/commit/b87358b0a2d8f904eb2798534d8797c48ded7e35) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b87358b0a2d8f904eb2798534d8797c48ded7e35..pull/476602/head))
Merge: [`9522becaf84971bbe557695e9c130fdf6db07b80`](https://github.com/NixOS/nixpkgs/commit/9522becaf84971bbe557695e9c130fdf6db07b80)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/20678233323

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476602-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nglfk2ixmvpnv2p91b7z4h8xf9nyfsib-uutils-diffutils-0.5.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476602-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5wm8nms1brdzdbsq0rc77x9qadk443j3-uutils-diffutils-0.5.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-476602-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8zn8pbd72cq1ayd68dg4xmwlzcfr81qn-uutils-diffutils-0.5.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-476602-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gd597gqg8b7szkvp6zhhyhzl8dsf6cqq-uutils-diffutils-0.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- uutils-diffutils

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- uutils-diffutils

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- uutils-diffutils

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- uutils-diffutils
