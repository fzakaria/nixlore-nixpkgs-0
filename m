From: "Orbsa" <Orbsa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] jagex-launcher: init at 0.1.8
Date: Thu, 30 Jul 2026 00:15:18 +0000
Message-ID: <547255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547255
X-GitHub-Login: Orbsa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  ## Description of changes

   Add the official Jagex Launcher for RuneScape game clients. This is an
   AppImage-based Electron application distributed by Jagex that provides
   access to Old School RuneScape and (soon) RuneScape 3 through the RuneLite client.

   Uses `appimageTools.wrapType2` to provide an FHS-compatible environment.

   ## Things done

   - Built on platform:
     - [x] x86_64-linux
     - [ ] aarch64-linux
     - [ ] aarch64-darwin
   - Tested, as applicable:
     - [ ] [NixOS tests] in [nixos/tests].
     - [ ] [Package tests] at `passthru.tests`.
     - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
   - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
   - [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
   - Nixpkgs Release Notes
     - [ ] Package update: when the change is major or breaking.
   - NixOS Release Notes
     - [ ] Module addition: when adding a new NixOS module.
     - [ ] Module update: when the change is significant.
   - [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
   - [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/547255
base-commit: 478c8314389ef60a6286b825d8ab363ab62f73bd
