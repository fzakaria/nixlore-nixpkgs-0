From: "jacobwinters" <jacobwinters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] evolvotron: init at 0.8.2
Date: Sat, 11 Jul 2026 21:19:38 +0000
Message-ID: <540858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540858
X-GitHub-Login: jacobwinters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Evolvotron is an evolutionary texture generator app ([gallery of outputs](https://web.archive.org/web/20231207202423/https://www.timday.com/share/evolvotron/gallery.html)) with a history going back to ~2003. I remember installing it from the Debian repositories when I got my first Linux box back in grade school and it was by far the coolest app on the machine. It's still being maintained and it's not available here, so naturally I had to package it.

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
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/540858
base-commit: 25de74a7cf86e4917018e78eea2311f806efc1d2
