From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu: 2.11.1 -> 2.12.0
Date: Wed, 04 Nov 2026 10:11:50 +0000
Message-ID: <583123.c6628154944@nixpkgs.nixlore.dev>
In-Reply-To: <583123@nixpkgs.nixlore.dev>
References: <583123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583123#issuecomment-6628154944
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`2ec0d14`](https://github.com/Defelo/nixpkgs-review-gha/commit/2ec0d14d35f29363fd79771112d22f0b6da774c6))

Command: `nixpkgs-review pr 583123 --tests`
Commit: [`c60a6ab7607109e04b74793da20172506e54089c`](https://github.com/NixOS/nixpkgs/commit/c60a6ab7607109e04b74793da20172506e54089c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c60a6ab7607109e04b74793da20172506e54089c..pull/583123/head))
Merge: [`454ff4d593c5bc94f0aadd160a771f1057a9f9e6`](https://github.com/NixOS/nixpkgs/commit/454ff4d593c5bc94f0aadd160a771f1057a9f9e6)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/41811330404/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nk5mj5fcgfwcz8drga2fr8j7hhcbpf49-ncdu-2.12.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vb0xfnzmvk1cx30xyk37vi0qgpp4hqnz-ncdu-2.12.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/j428h329z1kf9phrm09frj76x71wwy17-ncdu-2.12.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- ncdu

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- ncdu

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- ncdu
