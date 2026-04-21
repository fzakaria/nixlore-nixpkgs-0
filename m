From: "hamed-elfayome" <hamed-elfayome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] claude-usage-tracker: 3.0.3 -> 3.1.1
Date: Tue, 21 Apr 2026 19:59:18 +0000
Message-ID: <512176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512176
X-GitHub-Login: hamed-elfayome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update claude-usage-tracker from 3.0.3 to 3.1.1.

  https://github.com/hamed-elfayome/Claude-Usage-Tracker/blob/main/CHANGELOG.md

  Notable changes:

  v3.1.1:
  - Add Traditional Chinese (zh-Hant) localization (13 languages total)
  - Fix sign-in to always show fresh login page (proper Google SSO popup handling)
  - Fix cross-profile credential contamination
  - Fix menu bar items disappearing on config changes (stable autosave names)
  - Fix missing translations for multiprofile icon styles
  - UI improvements for credential entry views

  v3.1.0:
  - Right-click context menu on status bar icons
  - Per-element color customization for statusline
  - Weekly & extra usage segments in statusline
  - Active profile indicator
  - Nix installation option
  - Peak hours indicator
  - Multiple bug fixes

  Things done

  - Built on platform:
    - x86_64-linux
    - aarch64-linux
    - x86_64-darwin
    - aarch64-darwin
  - Tested, as applicable:
    - [NixOS tests] in [nixos/tests].
    - [Package tests] at passthru.tests.
    - Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
  - Ran nixpkgs-review on this PR. See [nixpkgs-review usage].
  - Tested basic functionality of all binary files, usually in ./result/bin/.
  - Nixpkgs Release Notes
    - Package update: when the change is major or breaking.
  - NixOS Release Notes
    - Module addition: when adding a new NixOS module.
    - Module update: when the change is significant.
  - Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/512176
base-commit: d986775985ed5411f9e2154d16185b845b935487
