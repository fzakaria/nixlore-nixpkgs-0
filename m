From: "sascha8a" <sascha8a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] foxglove-studio: remove hydraPlatforms to fix the merge bot
Date: Wed, 21 Oct 2026 07:35:14 +0000
Message-ID: <576723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576723
X-GitHub-Login: sascha8a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As can be seen in https://github.com/NixOS/nixpkgs/pull/576642, even though I am a maintainer of the package, I am unable to merge any updates. To fix this, I removed `hydraPlatforms = [ ];`.

## Things done


- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/576723
base-commit: d978ef8150cacc11212354574d277fa7562bae53
