From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] evil-winrm: fix startup with ruby 3.4
Date: Sat, 03 Oct 2026 20:40:00 +0000
Message-ID: <565331.c5973279373@nixpkgs.nixlore.dev>
In-Reply-To: <565331@nixpkgs.nixlore.dev>
References: <565331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565331#issuecomment-5973279373
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`139e4f4`](https://github.com/Defelo/nixpkgs-review-gha/commit/139e4f486626410a9651e9ad8cff877f4b5515b8))

Command: `nixpkgs-review pr 565331 --tests`
Commit: [`7da999631d9f9f7edc83020c1c8484b15ef25055`](https://github.com/NixOS/nixpkgs/commit/7da999631d9f9f7edc83020c1c8484b15ef25055) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7da999631d9f9f7edc83020c1c8484b15ef25055..pull/565331/head))
Merge: [`a705d4321c6ef1a7380b71a2d48d0246c2b141a0`](https://github.com/NixOS/nixpkgs/commit/a705d4321c6ef1a7380b71a2d48d0246c2b141a0)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/37152143385/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/jjbmjq0sk9wl81q58qxgwrqxfrh9xwj3-evil-winrm-3.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/i23racmn7hsjx1138hli1f9zj3slw2yq-evil-winrm-3.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ayx3c65s1h7y04cywh408h9l5ilprmfx-evil-winrm-3.7
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- evil-winrm

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- evil-winrm

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- evil-winrm
