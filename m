From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] various: switch to SRI hash format
Date: Mon, 09 Feb 2026 03:03:22 +0000
Message-ID: <488569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488569
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request updates the hash attribute for several NuGet package fetches in the `pkgs/top-level/dotnet-packages.nix` file. The main purpose is to replace the deprecated `sha256` attribute with the new `hash` attribute and update the hash values to match the new format required by recent versions of Nix.

Dependency hash attribute updates:

* Replaced the `sha256` attribute with `hash` for all affected NuGet package fetches, updating the hash values to the new format for packages such as `NUnit`, `NUnit.Console`, `MaxMind.Db`, `MaxMind.GeoIP2`, `StyleCop.MSBuild`, `StyleCopPlus.MSBuild`, `SharpFont`, `SmartIrc4net`, `FuzzyLogicLibrary`, `Open.NAT`, `Mono.Nat`, `NUnit.Runners`, `Newtonsoft.Json`, and `Paket`.

General maintenance:

* Ensured all hashes are up to date and compatible with the latest Nixpkgs standards, which helps prevent build failures and keeps the package definitions modern.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/488569
base-commit: fcd1e55e17571a81106cb5ff9f64cac27025f39b
