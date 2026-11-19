From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kicad: drop unused pytest-image-diff test dependency
Date: Thu, 19 Nov 2026 17:51:18 +0000
Message-ID: <590535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590535
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream KiCad stopped using pytest-image-diff in cef4b72b (https://gitlab.com/kicad/code/kicad/-/commit/cef4b72b) (2023) but still lists it in qa/tests/requirements.txt. Upstream issue: https://gitlab.com/kicad/code/kicad/issues/26107

The plugin is the only consumer of python3Packages.diffimg in nixpkgs, which has been unmaintained since 2021. This unblocks dropping both (which avoid me to maintain an unused package).

cc @korken89 @ryand56

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/590535
base-commit: 9cf156af3b25efa92a0e85ea7c56c9294eed1301
