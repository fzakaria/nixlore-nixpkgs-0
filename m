From: "jihoo12" <jihoo12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] shady: init at 0.3.0
Date: Wed, 11 Nov 2026 12:56:08 +0000
Message-ID: <586700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586700
X-GitHub-Login: jihoo12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add [Shady](https://github.com/gloaming-dusk/shady) 0.3.0, an experimental 3D Wayland compositor built on wlroots with Lua configuration and a C plugin API.

The package includes the compositor, `shadyctl`, bundled plugins, Tide configuration, and the `shady` / `shady-safe` login sessions. It uses the existing `wlroots_0_20` package and adds jihoo12 as maintainer.

Validation:
- Built on x86_64-linux with Nix sandboxing enabled; all nine Meson tests passed.
- Tested the installed compositor with the headless backend, including IPC queries, Lua evaluation, and graceful shutdown.
- Checked command-line entry points, session desktop files, Tide discovery, and `shady-rice eject tide`.
- Passed `nixfmt --check` and `git diff --check`.

Prepared with assistance from OpenAI Codex (GPT-6). Changes reviewed by the submitter.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/586700
base-commit: b79111f7ed738aca47826c5c61b3822276d0daf4
