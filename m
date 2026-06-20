From: "isakgb" <isakgb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] postgresqlPackages.timescaledb_toolkit: 1.21.0 -> 1.23.0
Date: Sat, 20 Jun 2026 19:34:59 +0000
Message-ID: <533695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533695
X-GitHub-Login: isakgb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates the timescaledb_toolkit postgres extension from 1.21.0 to 1.23.0.

Changelog: [https://github.com/timescale/timescaledb-toolkit/blob/main/Changelog.md](https://github.com/timescale/timescaledb-toolkit/blob/main/Changelog.md)


## Things done

- Updated timescaledb_toolkit to 1.23.0.
- Removed the broken marker when using postgres 18, as that is now working.
- Tested and verified that it works with postgres 15, 16, 17 and 18 on x86_64-linux.

I noticed that this was the only package using cargo-pgrx_0_12_6 and the new version uses 0_18_0. Should cargo-pgrx_0_12_6 be removed?

Both the old and new version of the package are broken on darwin. This change does not fix it.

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/533695
base-commit: 9a9e2ce6f5e515c5c51a05b8df82d1448e20e34d
