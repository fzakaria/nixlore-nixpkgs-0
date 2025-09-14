From: "WitteShadovv" <WitteShadovv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Sun, 14 Sep 2025 13:26:31 +0000
Message-ID: <442904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add Portmaster application firewall package and NixOS service module.

Portmaster is a free and open-source application firewall that puts you back in charge of your computer's network activity. This PR adds both the package definition and a NixOS service module for easy system integration.

Package is built from the official Debian package and includes the core firewall engine, web UI, and all necessary assets. The service module provides proper systemd integration with all required capabilities and security hardening.

https://safing.io/portmaster/

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] NixOS tests in nixos/tests.
  - [ ] Package tests at `passthru.tests`.
  - [ ] Tests in lib/tests or pkgs/test for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See nixpkgs-review usage.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/442904
base-commit: d461c26e9e45a0dec9812d9767ef83a538f378d6
