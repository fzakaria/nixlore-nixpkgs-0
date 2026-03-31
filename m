From: "Aietes" <Aietes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] smux: init at 0.3.1
Date: Tue, 31 Mar 2026 13:13:10 +0000
Message-ID: <505348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505348
X-GitHub-Login: Aietes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `smux`, a tmux session manager with fzf-powered session, project, folder, and template selection.

- Homepage: https://github.com/Aietes/smux
- Upstream release: https://github.com/Aietes/smux/releases/tag/v0.3.1

The package:
- builds from the tagged GitHub source with `rustPlatform.buildRustPackage`
- installs the `smux` binary
- installs zsh completions and man pages (generated at build time, guarded behind `stdenv.buildPlatform.canExecute stdenv.hostPlatform` so cross-compilation does not break)
- wraps the runtime PATH for `tmux`, `fzf`, and `zoxide` via `postFixup`

## Things done

- Built on platform(s):
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [x] Ran `nixpkgs-review` / `nix-build` on this PR locally (binary runs, completions, man pages, and PATH wrapper all verified).
- [x] Tested basic functionality of the binary in `./result/bin/`.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/505348
base-commit: cfc0295d882db2b13534716e5e40707e0a926258
