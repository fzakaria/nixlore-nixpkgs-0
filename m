From: "kronberger-droid" <kronberger-droid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sway-audio-idle-inhibit: 0.1.2 -> 0.2.0
Date: Sat, 09 Aug 2025 15:37:03 +0000
Message-ID: <432287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432287
X-GitHub-Login: kronberger-droid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  - Uses systemd/elogind Inhibit instead of wayland protocol
  - Remove wayland dependencies, add systemd dependency
  - Fixes issues with hidden surfaces not preventing idle

  See upstream release notes:
  https://github.com/ErikReider/SwayAudioIdleInhibit/releases/tag/v0.2.0

  ## Things done

  - Built on platform:
    - [x] x86_64-linux
    - [ ] aarch64-linux
    - [ ] x86_64-darwin
    - [ ] aarch64-darwin
  - Tested, as applicable:
    - [ ] [NixOS tests] in [nixos/tests].
    - [ ] [Package tests] at `passthru.tests`.
    - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core"
  functionality.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] Tested basic functionality of all binary files, usually in
  `./result/bin/`.
  - Nixpkgs Release Notes
    - [ ] Package update: when the change is major or breaking.
  - NixOS Release Notes
    - [ ] Module addition: when adding a new NixOS module.
    - [ ] Module update: when the change is significant.
  - [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and
  other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/432287
base-commit: e83eaf441be2138f1350b84eeb2ee685ca9c064d
