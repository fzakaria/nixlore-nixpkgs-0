From: "linusfri" <linusfri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Eden: fix glib gio error
Date: Tue, 14 Jul 2026 17:54:04 +0000
Message-ID: <541893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541893
X-GitHub-Login: linusfri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes GLib-GIO-ERROR when trying to open file chooser in eden GUI.

Settings schema 'org.gtk.Settings.FileChooser' is not installed. See [THIS](https://ryantm.github.io/nixpkgs/languages-frameworks/gnome/#ssec-gnome-common-issues-missing-schema) for reference.

fetchPatch was removed from arguments as it was unused.

This is my first time contributing to Nixpkgs, so please tell me if something is off in this PR.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/541893
base-commit: b179010a17606b8524443ea4d139817b840a631c
