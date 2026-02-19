From: "codyhahn" <codyhahn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] vintagestory-pre: init at 1.22.pre.3
Date: Thu, 19 Feb 2026 22:28:51 +0000
Message-ID: <492277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492277
X-GitHub-Login: codyhahn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add new package, `vintagestory-pre`, which provides the latest pre-release (unstable) version of the game.

Uses pname `vintagestory-pre` because `vintagestory` is used by the stable package. This also allows both the stable and pre-release versions to be installed concurrently, if desired.

Home page: https://www.vintagestory.at/
Latest pre-release notes: https://info.vintagestory.at/v1dot22#pre3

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/492277
base-commit: 7e90f7312e76a19dd2f3f351475a5639e26f88bf
