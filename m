From: "jontxux" <jontxux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.vdirsyncer: 0.20.0 -> 0.21.0
Date: Wed, 07 Oct 2026 09:48:15 +0000
Message-ID: <571238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571238
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pimutils/vdirsyncer/blob/v0.21.0/CHANGELOG.rst

Adds retrying for the `google` storage on rate limits and for transient network errors, and Python 3.14 support. `tenacity` is a new required dependency, added here.

Tested on x86_64-linux: the package test suite passes (407 passed), `nixosTests.vdirsyncer` passes, and I ran `sync` and `metasync` against my own Google calendars (with the `google` optional dependencies). Going back to 0.20.0 afterwards still syncs with the same status directory.

Version and hash were bumped with `nix-update`. I used Claude Code (claude-opus-5-5) to prepare the change, run the tests and write this description; I reviewed the diff myself.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] NixOS tests in nixos/tests.
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.
- [x] Follows the automation/AI policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571238
base-commit: e499c555cfea18eda4e06cf0aae9fb45ed25cb7e
