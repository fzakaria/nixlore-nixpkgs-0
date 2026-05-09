From: "beauremus" <beauremus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] porymap: init at 6.3.1
Date: Sat, 09 May 2026 04:41:45 +0000
Message-ID: <518264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518264
X-GitHub-Login: beauremus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Porymap is a custom map editor for the Pokémon generation 3 decompilation projects (pokeruby, pokeemerald, pokefirered).

https://github.com/huderlem/porymap

## Features:
- Built with Qt 6.
- Automatically extracts the application icon from project resources during build.
- Includes a desktop entry for application launchers.
- Wrapped with GTK 3 schemas to ensure native file dialogs work correctly on Linux.

## Things done

- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [x] Manual verification of the GUI and file dialogs (fixed GIO/GTK schema errors).
- [ ] Ran `nixpkgs-review` on this PR. (Optional, but recommended if you have it installed).
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits `CONTRIBUTING.md`, `pkgs/README.md`, `maintainers/README.md` and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/518264
base-commit: f9a6e62010275d2f3d721b775554340bf7cb8c8d
