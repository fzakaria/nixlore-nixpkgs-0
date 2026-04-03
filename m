From: "mudmaster556" <mudmaster556@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] asphalt: init at 2.0.2
Date: Fri, 03 Apr 2026 21:04:14 +0000
Message-ID: <506404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506404
X-GitHub-Login: mudmaster556
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `asphalt`, a CLI tool for uploading and referencing Roblox assets in code.

Homepage: https://github.com/jackTabsCode/asphalt

I packaged upstream version `2.0.0-rc.5` and verified that it builds and runs correctly on:
- aarch64-darwin
- x86_64-linux

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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

Note:
- upstream `2.0.0-rc.5` is the latest available release

---
GitHub: https://github.com/NixOS/nixpkgs/pull/506404
base-commit: a4caed96e39d0a66d9358029e6951829fe088d33
