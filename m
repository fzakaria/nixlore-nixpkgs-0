From: "DArtagan" <DArtagan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] worktrunk: 0.37.0 -> 0.50.0
Date: Wed, 06 May 2026 20:05:11 +0000
Message-ID: <517424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517424
X-GitHub-Login: DArtagan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version bump from 0.37.0 to 0.50.0. Changelog: https://github.com/max-sixty/worktrunk/blob/v0.50.0/CHANGELOG.md

Key changes since 0.37.0:
- First-class `wt <alias>` top-level dispatch (0.39.0)
- Sandbox/non-git-CWD test fixes (0.49.0, upstream issues #2615 and #2624 which were filed while packaging this)
- Experimental Azure DevOps and Gitea support (0.50.0)
- Per-worktree hook config resolution (0.50.0)

Two sandbox-related skips have been removed - they were fixed upstream in response to our reports.

## Things done

- Built on platform(s):
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- Nixpkgs Release Notes
  - N/A (no breaking changes to the package)
- NixOS Release Notes
  - N/A
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/517424
base-commit: deecf05d2b945954cf0310e4e556131e5e0ac4af
