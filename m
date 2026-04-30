From: "user-name-is-taken" <user-name-is-taken@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] confluence-cli: init at 2.1.8
Date: Thu, 30 Apr 2026 11:48:50 +0000
Message-ID: <515039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515039
X-GitHub-Login: user-name-is-taken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add confluence-cli, a Node.js-based command-line interface for interacting with Atlassian Confluence.

homepage: https://github.com/pchuri/confluence-cli

This package is built using buildNpmPackage with vendored dependencies via npmDepsHash.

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

Verified `confluence --help` and `confluence-cli --help` execute successfully.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/515039
base-commit: fada675d5d2b7fcec9c7fbced7c912325f511dee
