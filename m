From: "Vo1dSh4d0w" <Vo1dSh4d0w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] cloudfoundry-cli: added cli plugin support
Date: Mon, 12 Oct 2026 14:21:24 +0000
Message-ID: <573214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573214
X-GitHub-Login: Vo1dSh4d0w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds support for [Cloud Foundry CLI](https://github.com/cloudfoundry/cli) plugins managed by a new NixOS module. Added [Cloud Floudry CLI multiapps plugin](https://github.com/cloudfoundry/multiapps-cli-plugin) under a new group cloudfoundryCliPlugins.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [x] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Used Claude Code to gain help with nixpkgs standards, checked and tested manually by myself. I declare myself responsible for maintaining the new NixOS module and the multiapps plugin.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/573214
base-commit: 911864ef7c03497c2148cde35227ce566270f6f7
