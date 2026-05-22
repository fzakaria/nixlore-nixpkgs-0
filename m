From: "tembleking" <tembleking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.jsonschema-rs: 0.39.0 -> 0.46.5
Date: Fri, 22 May 2026 09:10:52 +0000
Message-ID: <522966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522966
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps `jsonschema-rs` from 0.39.0 to 0.46.5. Needed because an upcoming `schemathesis` packaging pins `jsonschema-rs>=0.46.4`.

Changelog: <https://github.com/Stranger6667/jsonschema/blob/python-v0.46.5/crates/jsonschema-py/CHANGELOG.md>

Two test files that depend on the upstream JSON Schema Test Suite (fetched as a git submodule, not shipped in the sdist) are skipped via `disabledTestPaths`. The remaining 519 tests pass.

###### Things done

- Built on platform(s)
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- [x] Tested via `nix-build`
- [x] Test suite (`pytestCheckHook`) passes — 519 passed, 1 xfailed
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/522966
base-commit: 43d1746b5fd23b7c990ab5cf005e6258d106a9a2
