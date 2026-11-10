From: "kixelated" <kixelated@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] playwright-driver, python3Packages.playwright: 1.64.1 -> 1.65.0
Date: Tue, 10 Nov 2026 00:06:58 +0000
Message-ID: <585789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585789
X-GitHub-Login: kixelated
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps Playwright to 1.65.0 (Chromium 158, Firefox 159) via `pkgs/development/web/playwright/update.sh`.

- https://github.com/microsoft/playwright/releases/tag/v1.65.0
- https://github.com/microsoft/playwright-python/releases/tag/v1.65.0

Notes:
- playwright-python v1.65.0 sets `DRIVER_VERSION` to a commit SHA (`a1f35e19…`, identical to playwright's `v1.65.0` tag) rather than a version, so `update.sh` aborted. It now falls back to the python release version when no semver is found.
- `driver-location.patch` is rebased: upstream rewrote `compute_driver_executable` to raise when no bundled Node.js is present.
- `playwright-mcp` 0.0.83 -> 0.0.84 is bumped by the same script.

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
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

Built: `playwright-driver`, `playwright-driver.browsers`, `python3Packages.playwright`, `playwright-mcp` (x86_64-linux).

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

(Written by Claude Opus 5.5 with low effort)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/585789
base-commit: b7050e24b632e9810b7f8ae4d6794987d7213d2b
