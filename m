From: "shichirouji21" <shichirouji21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] repoconductor, himitsu-bako: init
Date: Fri, 29 May 2026 13:58:05 +0000
Message-ID: <525584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525584
X-GitHub-Login: shichirouji21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adds two command-line tools maintained by `shichirouji21`:

- `repoconductor` 1.4.0: terminal dashboard for managing multiple git repositories
- `himitsu-bako` 1.1.0: encrypted clipboard-backed secret storage using age

Also adds `shichirouji21` to the maintainer list.

## Things done

- Built on platform(s): x86_64-linux
- `nix-build -A repoconductor`
- `./result/bin/repoconductor --version`
- `nix-build -A himitsu-bako`
- `./result/bin/himitsu-bako --version`
- `nix-build lib/tests/maintainers.nix`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/525584
base-commit: 74596aa065b8a0a8453707acfa3bc7932e9ecd77
