From: "nixosclaw" <nixosclaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zeroclaw: 0.7.5 -> 0.8.0
Date: Sun, 14 Jun 2026 05:52:10 +0000
Message-ID: <531563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531563
X-GitHub-Login: nixosclaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zeroclaw 0.8.0 release: https://github.com/zeroclaw-labs/zeroclaw/releases/tag/v0.8.0
Changes:
- Update version, src hash, cargoHash, and npmDepsHash for 0.8.0
- Drop add-api-generated-stub.patch: upstream v0.8.0 no longer imports api-generated.ts (now uses ../types/api), so the stub is obsolete
- Fix `meta.changelog` to link to GitHub Releases instead of CHANGELOG.md (which doesn't exist at the release tag)
- Darwin fix: Added 3 new checkFlags to skip commands::update::tests::* tests that fail due to sandbox restrictions (wiremock).

- Built on platform:
  - [ x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/531563
base-commit: ced83bf436fa47e19e93fdbdbfa5b459f5ada7c0
