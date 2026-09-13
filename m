From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rtk: 0.47.0 -> 0.49.0
Date: Sun, 13 Sep 2026 05:20:51 +0000
Message-ID: <562775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562775
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/rtk-ai/rtk/blob/v0.49.0/CHANGELOG.md

Also skips the `signalled_run_still_prints_captured_output` test: it waits on a shim subprocess that never gets scheduled inside the build sandbox, so it only ever fails on its own 60s timeout. The rest of the suite still runs.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Assisted-by: Claude Code (claude-opus-5)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/562775
base-commit: ba3c3d84708563f82543c517b711876e34780222
