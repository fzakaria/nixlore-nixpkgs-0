From: "Macbucheron1" <Macbucheron1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] exegol-mcp: init at 1.0.0
Date: Tue, 31 Mar 2026 11:37:38 +0000
Message-ID: <505277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505277
X-GitHub-Login: Macbucheron1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `exegol-mcp` at 1.0.0

Exegol is a cybersecurity toolkit in the form of a docker container.
This package is the mcp server for the (already packaged) package exegol.
For cybersecurity professional & enthusiast, this package help to leverage the use of IA inside of exegol.

Homepage: https://github.com/ThePorgs/Exegol-MCP/tree/1.0.0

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.

  Commands run:
  - `nix build -L .#exegol-mcp`
  - `export NIXPKGS_ALLOW_UNFREE=1; nix run .#exegol-mcp --impure -- --help`

https://github.com/user-attachments/assets/f8bb4132-8f02-47d7-823d-5e9010d9484f

- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/505277
base-commit: 062ab017f37a911c871aee48113e2d77139b0504
