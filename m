From: "user71424q" <user71424q@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gokapi-cli: init at 2.2.4
Date: Fri, 05 Jun 2026 18:45:10 +0000
Message-ID: <528534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528534
X-GitHub-Login: user71424q
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds the official Gokapi CLI binary from the existing Gokapi source package.

  Upstream ships and documents the CLI under `cmd/cli-uploader`, while the existing nixpkgs `gokapi` package only exposes the server binary from `cmd/gokapi`.

  Homepage: https://github.com/Forceu/Gokapi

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
  - [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
  - Nixpkgs Release Notes
    - [ ] Package update: when the change is major or breaking.
  - NixOS Release Notes
    - [ ] Module addition: when adding a new NixOS module.
    - [ ] Module update: when the change is significant.
  - [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
  - [x] Follows the [automation/AI policy].

  Tested:
  - `nixfmt --check pkgs/by-name/go/gokapi-cli/package.nix`
  - `nix-build -A gokapi-cli --no-out-link`
  - `gokapi-cli help`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/528534
base-commit: 7dafc48c91b02f143cd5e80327fb238a90214cac
