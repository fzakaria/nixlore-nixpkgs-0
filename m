From: "iamppborah" <iamppborah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] herdr-core: 0.1.20 -> 0.1.22, herdr-desktop: 0.1.15 -> 0.1.16
Date: Mon, 23 Nov 2026 09:38:52 +0000
Message-ID: <592043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592043
X-GitHub-Login: iamppborah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:
- https://github.com/herdrdev/herdr-core/releases/tag/v0.1.22
- https://github.com/herdrdev/herdr-app/blob/v0.1.16/CHANGELOG.md

- herdr-core: the `/var/tmp` substitution list follows upstream's test files (tests now go through a `HC_TEST_TMPDIR` helper in src/lib.rs); the foreground.rs workaround is dropped, herdrdev/herdr-core#229 is in this release.
- herdr-desktop: same `/var/tmp` list update (`HERDR_TEST_TMPDIR` helper in src/main.rs).
- zigDeps hashes unchanged: every `build.zig.zon` is identical to the previous release.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin (herdr-core with its tests; herdr-desktop's tests are Linux-only)
- Tested basic functionality of all binary files: `hc --version`, `herdr-app --version`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/592043
base-commit: 5e84f0d6f71ba01c27703f456b3a07bc426f15ec
