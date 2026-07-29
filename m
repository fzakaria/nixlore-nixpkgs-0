From: "potoo0" <potoo0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mihomo-tui: init at 0.6.0
Date: Wed, 29 Jul 2026 14:48:20 +0000
Message-ID: <547113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547113
X-GitHub-Login: potoo0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


Supersedes #480592.

#480592 packages the outdated v0.2.2 release. This PR packages the current v0.6.0 release and will be maintained by the upstream author.

## Description of changes

Adds [mihomo-tui](https://github.com/potoo0/mihomo-tui), a TUI dashboard for monitoring and managing Mihomo through its REST API.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
  - [x] Tested basic functionality: `mihomo-tui --version` -> `mihomo-tui 0.6.0 - v0.6.0(2026-10-31)`.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/547113
base-commit: df1e6651c16c38563a164037647a5f00704b3e41
