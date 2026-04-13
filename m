From: "Kruemmelspalter" <Kruemmelspalter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/autokuma: init module
Date: Mon, 13 Apr 2026 12:42:02 +0000
Message-ID: <509556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509556
X-GitHub-Login: Kruemmelspalter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

enables declarative configuration of uptime kuma monitors using pkgs.autokuma (see  https://github.com/BigBoot/AutoKuma)

@JulienMalka maybe you want to look over this as you're maintaining the uptime-kuma module?

~I don't know what exactly is meant by "NixOS Release Notes / Module addition: when adding a new NixOS module.", please tell me if I should add something somewhere ^^~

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

- [x] module path fits the guidelines
- [x] module tests, if any, succeed on ARCHITECTURE
- [x] module tests, if any, are added to package `passthru.tests`
- [x] options have appropriate types
- [x] options have default
- [x] options have example
- [x] options have descriptions
- [x] No unneeded package is added to `environment.systemPackages`
- [x] `meta.maintainers` is set
- [x] module documentation is declared in `meta.doc`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/509556
base-commit: 36fed389e09f027899ed18fa9f7e2808e43a2024
