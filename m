From: "samuelskovbakke" <samuelskovbakke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] fetch: 2.1.0 -> 2.3.0
Date: Fri, 21 Aug 2026 19:32:40 +0000
Message-ID: <555176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555176
X-GitHub-Login: samuelskovbakke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `fetch` from 2.1.0 to 2.3.0.

Changelog: https://github.com/areofyl/fetch/releases/tag/v2.3.0

Notable: this release includes a security fix for command injection via popen() during version-string extraction, alongside new fields (cursor, display manager, GPU labeling) and various fixes. No new build inputs required.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/555176
base-commit: 4f3ab9c0bc6d042255481db7bf5bb5a7231c5697
