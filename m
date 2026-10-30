From: "ZaferOrucoglu" <ZaferOrucoglu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linuxPackages.tuxedo-drivers: 4.20.1 -> 4.25.0
Date: Fri, 30 Oct 2026 04:55:58 +0000
Message-ID: <580808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580808
X-GitHub-Login: ZaferOrucoglu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update tuxedo-drivers to 4.25.0 for compatibility with Linux 6.13+ / 7.x kernels (refactored `clevo_acpi` to platform driver).
- Remove `$(MAKEFLAGS)` in Makefile which caused bash syntax errors with kmodigest module signing (`cmd_sign`).
- Update udev, hwdb, and modprobe installation paths to reflect upstream directory layout changes (`files/usr/...`).

> **AI / Automation Disclosure:**  
> The issue analysis and package update were researched with assistance from an LLM tool (Antigravity with Gemini 3.8 Flash), then manually reviewed and tested locally on Linux 7.3.0.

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
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/580808
base-commit: fbab1a99cd5c6588c46d8cd0a6d7a1e7144e3322
