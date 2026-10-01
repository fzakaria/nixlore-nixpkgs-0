From: "TadeasDitte" <TadeasDitte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] laravel: 5.25.3 -> 5.32.0
Date: Thu, 01 Oct 2026 15:45:10 +0000
Message-ID: <569061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569061
X-GitHub-Login: TadeasDitte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `laravel` (the Laravel installer) from 5.25.3 to 5.32.0.

Changelog: https://github.com/laravel/installer/releases/tag/v5.32.0

Upstream doesn't commit a `composer.lock`, so I regenerated the one kept in `pkgs/by-name/la/laravel/` from the new release's `composer.json` and updated `vendorHash` 

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
- [ ] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/569061
base-commit: 376dd4e05086ae6cefbb45e0aa13b338eabcaf1e
