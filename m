From: "Mag1cByt3s" <Mag1cByt3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] apachetomcatscanner: Remove urllib3 DEFAULT_CIPHERS to support urllib3 2.x & Fix mainProgram executable
Date: Mon, 26 Jan 2026 03:12:51 +0000
Message-ID: <483857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483857
X-GitHub-Login: Mag1cByt3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove urllib3.util.ssl_.DEFAULT_CIPHERS so the CLI no longer crashes with urllib3 2.x.

## Things done
  - Built on platform:
      - [x] x86_64-linux
      - [ ] aarch64-linux
      - [ ] x86_64-darwin
      - [ ] aarch64-darwin
  - Tested, as applicable:
      - [ ] [NixOS tests] in [nixos/tests].
      - [ ] [Package tests] at passthru.tests.
      - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
  - [x] Ran nixpkgs-review on this PR. See [nixpkgs-review usage].
  - [x] Tested basic functionality of all binary files, usually in ./result/bin/.
  - Nixpkgs Release Notes
      - [ ] Package update: when the change is major or breaking.
  - NixOS Release Notes
      - [ ] Module addition: when adding a new NixOS module.
      - [ ] Module update: when the change is significant.
  - [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

## Checks done
  - `nix build .#apachetomcatscanner`
  - `./result/bin/apachetomcatscanner --help`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/483857
base-commit: 19ecd583c2b44d2d11d14afed4fb66dab00aefa4
