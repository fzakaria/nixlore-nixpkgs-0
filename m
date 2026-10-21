From: "joshperry" <joshperry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [26.05] python3Packages.aioimaplib: fix tests
Date: Wed, 21 Oct 2026 21:25:10 +0000
Message-ID: <577025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577025
X-GitHub-Login: joshperry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Backport a fix to aioimaplib tests from #561478 

This same issue exists on python 3.13 on 26.05. I wasn't sure if it's worth renaming the patch filename so this is a clean cherry-pick.

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577025
base-commit: da6dc0e7b26060f2f71ce3ef7088fb56ee44fa36
