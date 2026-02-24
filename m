From: "Gustlik501" <Gustlik501@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gogcli: init at 0.11.0
Date: Tue, 24 Feb 2026 23:29:31 +0000
Message-ID: <493842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493842
X-GitHub-Login: Gustlik501
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add new package `gogcli` (Google Workspace CLI) at `pkgs/by-name/go/gogcli/package.nix`.

This packages upstream `steipete/gogcli` version `0.11.0`, builds the `gog` binary
from `cmd/gog`, and sets `meta.mainProgram = "gog"`.

Homepage: https://github.com/steipete/gogcli
Changelog/releases: https://github.com/steipete/gogcli/releases/tag/v0.11.0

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
  - [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other
  READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/493842
base-commit: 1393b0f767fe154b4b8d3ceef06ac7cce523500d
