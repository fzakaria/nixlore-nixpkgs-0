From: "g0dm0d" <g0dm0d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jibri: 8.0-183-g7b406bf -> 8.0-205-g206e038
Date: Mon, 03 Aug 2026 02:56:49 +0000
Message-ID: <548655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548655
X-GitHub-Login: g0dm0d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/jitsi/jibri/compare/7b406bf...206e038

switched jdk11 -> jre_headless, since the updated jar requires Java 17+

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
GitHub: https://github.com/NixOS/nixpkgs/pull/548655
base-commit: e435af0d31b514bc4fff3e4ae63ebc3abb2beeac
