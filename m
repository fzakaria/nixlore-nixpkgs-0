From: "Shiven0504" <Shiven0504@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] olivetin: 2025.11.25 -> 3000.11.1
Date: Sat, 07 Mar 2026 16:53:00 +0000
Message-ID: <497635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497635
X-GitHub-Login: Shiven0504
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #497609 (CVE-2026-30233): View permission not being checked when returning dashboards.

Changelog: https://github.com/OliveTin/OliveTin/releases/tag/3000.11.1
Diff: https://github.com/OliveTin/OliveTin/compare/2025.11.25...3000.11.1

### Changes

- Version bump `2025.11.25` → `3000.11.1`
- Removed `update-go-sum.patch` (upstream `go.sum` now includes the `testify v1.11.1` hash)
- Removed stale `substituteInPlace` for `webuiServer_test.go` (file is now empty upstream)
- Updated `update.sh` version regex to match new `3000.x.x` versioning scheme

> **Note:** Hashes are placeholders (`sha256-AAA...`) and need to be updated on a nix system. I don't have access to a nix builder.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/497635
base-commit: abff08d51421bc3383671d17d1fc6fd95a66b84b
