From: "sebastienrousseau" <sebastienrousseau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] noya-cli: init at 0.0.31
Date: Thu, 03 Sep 2026 17:24:58 +0000
Message-ID: <559604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559604
X-GitHub-Login: sebastienrousseau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New package: noya-cli provides `noyafmt` and `noyavalidate`, a YAML formatter and JSON Schema 2020-12 validator built on the pure-Rust noyalib library (no unsafe code, 406/406 on the official YAML test suite). Homepage: https://github.com/sebastienrousseau/noya-cli. Upstream ships signed tags, SLSA-attested release artifacts, and a CycloneDX SBOM per release.

Built from the v0.0.31 tag with `cargoLock.lockFile` (the upstream lockfile at release tags is registry-only), installing both binaries plus their generated manpages and shell completions.

Drafted with LLM assistance (Claude), with the expression reviewed and the submission driven by the submitter. I am the upstream maintainer, on aarch64-darwin without a Linux builder, so the expression is syntax-validated but not yet built here; an ofborg build would be appreciated.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/559604
base-commit: 347c873e7a42da400d8f938cc12cfcd691e8b728
