From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chef-cli: 5.6.23 -> 6.1.29
Date: Fri, 24 Apr 2026 17:05:36 +0000
Message-ID: <513120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513120
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request updates the `chef-cli` package and its dependencies to newer versions and makes several improvements to the gemset used in `pkgs/by-name/ch/chef-cli`. The main changes include upgrading the `chef-cli` gem and related libraries, adding new dependencies, and removing some unused gems to keep the environment up to date and compatible.

Dependency upgrades:

* Upgraded `chef-cli` to version 6.1.29 and updated its dependencies in both `Gemfile` and `gemset.nix` for improved features and compatibility.

* Updated key dependencies such as `chef`, `chef-config`, `chef-vault`, `ohai`, and multiple `aws-sdk-*` gems to their latest versions.

Dependency additions and removals:

* Added new gems: `bcrypt_pbkdf`, `chef-licensing`, `csv`, `ed25519`, and `syslog` to support new features and requirements.

Other dependency updates:

* Upgraded several utility and supporting gems such as `addressable`, `ffi`, `httpclient`, `pastel`, and others to their latest versions for security and stability.
Dependency configuration changes:

* Updated dependency lists for `chef`, `chef-cli`, and `ohai` to reflect new requirements and ensure all necessary libraries are included.

These changes help keep the `chef-cli` environment current, secure, and compatible with the latest upstream releases.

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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/513120
base-commit: 6560fb8894ddc65064c4ce252e39d003b1bc22ca
