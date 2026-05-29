From: "oschrenk" <oschrenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] infat: 3.0.3 -> 3.1.2
Date: Fri, 29 May 2026 01:12:46 +0000
Message-ID: <525410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525410
X-GitHub-Login: oschrenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Updates `infat` 3.0.3 -> 3.1.2.

The upstream `v3.1.2` tag ships [`infat-cli/Cargo.toml`](https://github.com/philocalyst/infat/blob/v3.1.2/infat-cli/Cargo.toml) with `version = "3.1.1"`, so the built binary reports `infat-cli 3.1.1`. This makes `versionCheckHook` fail the install check, so `doInstallCheck` is disabled with an explanatory comment until upstream aligns the crate version with the release tag.

cc maintainer @mirkolenz

###### Things done

- Bumped via `nix-update`; `nixfmt-rfc-style` clean.
- Built and ran on aarch64-darwin (`infat` is `platforms = lib.platforms.darwin`): `nix-build -A infat` succeeds and `result/bin/infat` runs.
- [x] Built on platform(s)
  - [x] aarch64-darwin
  - [ ] x86_64-darwin
  - [ ] aarch64-linux
  - [ ] x86_64-linux
- [x] Tested compilation of all packages that depend on this change. Note: infat has no reverse dependencies.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/525410
base-commit: 3be3344b41745c984617bed2e26e3317e6f929ba
