From: "tgulacsi" <tgulacsi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] freerdp: compile with SDL3
Date: Thu, 04 Dec 2025 20:32:09 +0000
Message-ID: <467919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467919
X-GitHub-Login: tgulacsi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With SDL2, sdl-freerdp prints the following warning: "As replacement there is a SDL3 based client available." "If you are interested in keeping %s alive get in touch with the developers"

This very small change is just changes the used library from SDL2 to sdl3.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/467919
base-commit: e019ef2611fa67e169327177e113c274e924d22d
