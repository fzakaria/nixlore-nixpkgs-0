From: "Dichgrem" <Dichgrem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gui-for-singbox: 1.19.0 -> 1.21.0
Date: Sat, 14 Mar 2026 09:00:45 +0000
Message-ID: <499782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499782
X-GitHub-Login: Dichgrem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update gui-for-singbox from 1.19.0 to 1.21.0.

Changelog: https://github.com/GUI-for-Cores/GUI.for.SingBox/releases/tag/v1.21.0

Changes required beyond version bump:
- Updated `vendorHash` and `pnpmDeps.hash` for new dependencies
- Updated `xdg-path-and-restart-patch.patch`: the XDG path hunk is no longer needed as upstream now uses `os.Executable()` to set `BasePath` in `CreateApp`; kept only the `RestartApp` hunk which still applies
- Added `go_1_26` as the build Go toolchain since `go.mod` now requires `go 1.26`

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
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/499782
base-commit: 99d8275183c98233996c5922832aa8180871e2df
