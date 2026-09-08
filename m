From: "adibhanna" <adibhanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zennotes-desktop: 2.45.0 -> 2.57.0
Date: Tue, 08 Sep 2026 20:56:43 +0000
Message-ID: <561418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561418
X-GitHub-Login: adibhanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `zennotes-desktop` to v2.57.0. This is the three-line version and hash bump on nixpkgs master at `20ed14a09e397116078e9ab45dc2aaceed7768f9`, whose package is 2.45.0. It restacks the earlier bumps in this PR so master moves straight to the current release.

Changelog: https://github.com/ZenNotes/zennotes/releases/tag/v2.57.0

Verification:

- The source and npm fixed-output hashes were computed by the upstream Nix update workflow using `nix-prefetch-github` and `prefetch-npm-deps` (ZenNotes/zennotes run [36478695469](https://github.com/ZenNotes/zennotes/actions/runs/36478695469)).
- That workflow built the upstream desktop Nix package on x86_64-linux. The main-branch rebuild from the committed hashes also passed in run [36479600754](https://github.com/ZenNotes/zennotes/actions/runs/36479600754), including package validation and the headless smoke-launch step, at commit `6eef2da3`.
- Only `version`, `npmDepsHash`, and the source `hash` change. The build phases and the upstream Electron pin are retained.
- The exact nixpkgs derivation was not built locally because Nix is unavailable on the release host. This PR relies on nixpkgs CI for that final source build; the upstream CI check packages the released desktop binary.

- Built on platform (exact nixpkgs derivation):
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and core functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`).
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other contributing docs.
- [x] Upstream desktop package build-verified on x86_64-linux.

[NixOS tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/561418
base-commit: fa5f79978017a404ddf4c3b72c28f4f7f006007e
