From: "rohi-devs" <rohi-devs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] zoho-mail-desktop: init at 1.7.1
Date: Tue, 18 Nov 2025 17:57:57 +0000
Message-ID: <462953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462953
X-GitHub-Login: rohi-devs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the desktop client for Zoho Mail, distributed as an AppImage.
Includes `.desktop` entry and icons.

Upstream license is proprietary so meta.license = licenses.unfree.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin

- Tested, as applicable:
  - [ ] NixOS tests in nixos/tests.
  - [ ] Package tests at passthru.tests.
  - [ ] Tests in lib/tests or pkgs/test.

- [x] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in ./result/bin/.

- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.

- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/462953
base-commit: a7e3137d88f4f0d72413f68e10fbf737ace2a2cf
