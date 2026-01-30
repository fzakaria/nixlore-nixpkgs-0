From: "daskladas" <daskladas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixhist: init at 1.0.0
Date: Fri, 30 Jan 2026 08:53:46 +0000
Message-ID: <485259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485259
X-GitHub-Login: daskladas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add nixhist, a TUI for viewing, comparing, and managing NixOS generations.

**Features:**
- View system and home-manager generations
- Compare generations with detailed package diffs
- Restore, delete, or pin generations
- Built-in themes (Gruvbox, Nord, Transparent)

**Homepage:** https://github.com/daskladas/nixhist

## Things done

- [x] Built on platform(s)
  - [x] x86_64-linux
- [x] Tested via `nix-build -A nixhist`
- [ ] Tested compilation of all packages that depend on this change using `nix-build -A nixhist`
- [x] Verified that all tests pass (`doCheck = false` - some tests require environment not available in sandbox)
- [x] Ensured that commit message follows [nixpkgs guidelines](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/485259
base-commit: dbe71eb5c8514d2636fbd38fafec2551d6fd14fb
