From: "mbwilding" <mbwilding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] mbwilding packages: init dtctl, github-copilot, open-ecc, power-platform-toolbox, steam-achievement-manager
Date: Fri, 19 Jun 2026 09:03:10 +0000
Message-ID: <533232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533232
X-GitHub-Login: mbwilding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> PR description and package derivations produced with AI assistance (OpenCode, claude-sonnet-4.6) and manually reviewed.

Adds 5 packages maintained by `mbwilding`, plus the maintainer entry. Each package is a separate commit for independent review.

- `dtctl` — CLI for the Dynatrace platform: https://github.com/dynatrace-oss/dtctl
- `github-copilot` — GitHub Copilot desktop app: https://github.com/github/app
- `open-ecc` — Unofficial Elgato Command Centre cross-platform CLI: https://github.com/mbwilding/open-ecc
- `power-platform-toolbox` — Desktop app for managing Microsoft Power Platform resources: https://www.powerplatformtoolbox.com
- `steam-achievement-manager` — Steam Achievement Manager CLI: https://github.com/mbwilding/steam-achievement-manager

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
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/533232
base-commit: 6ff10cd6ac9bf61ddb261bb615bb2b79e846f7a9
