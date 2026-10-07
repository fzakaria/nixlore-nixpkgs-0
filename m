From: "jontxux" <jontxux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libqalculate: 5.13.0 -> 5.13.1
Date: Wed, 07 Oct 2026 10:43:09 +0000
Message-ID: <571269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571269
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Qalculate/libqalculate/releases/tag/v5.13.1

Library-only bugfix release (fixes a crash calculating `e^x=ln(x)` when `x` is assumed real). `qalculate-gtk` and `qalculate-qt` stay at 5.13.0 upstream, and both still build against it.

Version and hash were bumped with `nix-update`. Tested on x86_64-linux: `qalc --version` reports 5.13.1 and a scripted comparison of 24 expressions (arithmetic, unit conversion, calculus, matrices, bases) gives the same output as 5.12.0; `plot()` opens gnuplot through the hardcoded path.

I used Claude Code (claude-opus-5-5) to prepare the update, run the tests and write this description; I reviewed the diff.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits CONTRIBUTING.md, pkgs/README.md, maintainers/README.md and other READMEs.
- [x] Follows the automation/AI policy.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/571269
base-commit: f95df45439a2c201356643a828fdc608ec9b8374
