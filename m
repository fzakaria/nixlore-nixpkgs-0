From: "adibhanna" <adibhanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zennotes-desktop: 2.60.0 -> 2.61.0
Date: Fri, 02 Oct 2026 23:38:42 +0000
Message-ID: <569616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569616
X-GitHub-Login: adibhanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `zennotes-desktop` to v2.61.0. The diff changes only the version, npm dependency hash, and source hash from nixpkgs' 2.60.0 package; the managed-install substitution and build phases are untouched.

Changelog: https://github.com/ZenNotes/zennotes/releases/tag/v2.61.0

Verification:

- The source hash is the `fetchFromGitHub` tag tarball's: `nix store prefetch-file --unpack https://github.com/ZenNotes/zennotes/archive/refs/tags/v2.61.0.tar.gz`. The same command reproduces this package's current 2.60.0 hash for the v2.60.0 tag.
- The npm dependency hash was computed by `prefetch-npm-deps` in the upstream [Nix update workflow](https://github.com/ZenNotes/zennotes/actions/runs/37078241465); for 2.60.0 that workflow's value equals the one in this package.
- The upstream desktop Nix package [rebuilt on main](https://github.com/ZenNotes/zennotes/actions/runs/37078403704) at `fcd44f09`, including package layout, linked-library validation, and the headless smoke-launch step.
- The exact nixpkgs derivation was not built locally because Nix is unavailable on the release host. This PR relies on nixpkgs CI for that final source build.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/569616
base-commit: 0ca50e9e0a8656ff36c3f912c7c3d71a567da015
