From: "Michael-K-Williams" <Michael-K-Williams@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] EDHM-UI: init at 3.0.46
Date: Sat, 06 Sep 2025 00:59:42 +0000
Message-ID: <440557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440557
X-GitHub-Login: Michael-K-Williams
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add `edhm-ui` version 3.0.46 - Elite Dangerous HUD Mod Manager, a GUI application for managing HUD modifications in the Elite Dangerous space simulation game.

  **What the application does:**
  - Provides a user-friendly interface for installing and configuring HUD color themes
  - Manages HUD modifications for both Elite Dangerous: Horizons and Odyssey expansions
  - Includes preset HUD configurations and custom theme creation tools
  - Handles mod installation, backup, and restoration functionality

This package enables NixOS users to edit their HUD in Elite Dangerous more interactively, with a GUI, stopping them from needing to manually edit GraphicsConfiguration.xml within the game files.

  **Redistribution Permission:** The copyright holder Fred89210 has granted explicit permission for EDHM
   to be redistributed as part of the EDHM-UI package in Nixpkgs (see REDISTRIBUTION_EXCEPTION.md in the
   EDHM repository).

  ## Things done

  - Built on platform:
    - [x] x86_64-linux
  - Tested, as applicable:
    - [x] Ran `nixpkgs-review` on this PR
    - [x] Tested basic functionality of all binary files, usually in `./result/bin/`
  - [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md),
  [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md),
  [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other
  READMEs

  ---

  Add a 👍 [reaction](https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/) to [pull requests you find important](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc).

  ---

  **Key changes from reviewer feedback:**
  - Uses `fetchzip` instead of `fetchurl` for better source handling
  - Uses modern `hash` instead of `sha256`
  - Implements `stdenv.mkDerivation (finalAttrs: {)` pattern
  - Uses `makeBinaryWrapper` and proper desktop integration
  - Selective file installation (excludes unnecessary system libraries)
  - Addresses all licensing concerns with explicit redistribution permission

---
GitHub: https://github.com/NixOS/nixpkgs/pull/440557
base-commit: 3fbf1deaea8d8c0c14134a7637317d111327f841
