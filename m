From: "xesxen" <xesxen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Bump perlPackages.Zonemaster*, add perlPackages.MIMEBase32
Date: Mon, 16 Mar 2026 21:40:11 +0000
Message-ID: <500523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500523
X-GitHub-Login: xesxen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumped Zonemaster::CLI and its direct dependencies to the latest version. This introduces a new perlPackage MIMEBase32 as a dependency of Zonemaster::LDNS.

MIMEBase32: 1.303
perlPackages.ZonemasterLDNS: 3.2.0 -> 5.0.2
perlPackages.ZonemasterEngine: 4.6.1 -> 8.1.1
perlPackages.ZonemasterCLI: 6.000003 -> 8.0.1

Changelogs:
- [Zonemaster::CLI](https://github.com/zonemaster/zonemaster-cli/blob/master/Changes)
- [Zonemaster::Engine](https://github.com/zonemaster/zonemaster-engine/blob/master/Changes)
- [Zonemaster::LDNS](https://github.com/zonemaster/zonemaster-ldns/blob/master/Changes)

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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/500523
base-commit: b68b3513b43a1e36e566c5c1ae4f5634bc22c11d
