From: "id3v1669" <id3v1669@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wayshot: 1.5.0 -> 1.6.0 & fix manpages & update packaging & update meta
Date: Sat, 08 Aug 2026 14:41:40 +0000
Message-ID: <550504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550504
X-GitHub-Login: id3v1669
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



## Things done

- Updated package and packaging(ditch deps that are meant for lib and not wayshot itself)
- Fix man pages generation
- Update meta

Why no default features with feature flags: 
otherwise we run checks for libwayshot that requires extra deps and we don't utilize all of them within the package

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
GitHub: https://github.com/NixOS/nixpkgs/pull/550504
base-commit: 767d2a3ea3383b3a2774d908451c4bad131d33da
