From: "meenzen" <meenzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] zammad: 7.2.3 -> 7.3.1
Date: Sat, 05 Dec 2026 20:55:32 +0000
Message-ID: <598102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598102
X-GitHub-Login: meenzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelogs:

- https://zammad.com/en/product/releases/7-3
- https://zammad.com/en/product/releases/7-3-1

This is a security update. Fixes:

- [GHSA-825g-fp4p-9rf5](https://github.com/zammad/zammad/security/advisories/GHSA-825g-fp4p-9rf5)
- [GHSA-58gc-x37j-xv3x](https://github.com/zammad/zammad/security/advisories/GHSA-58gc-x37j-xv3x)
- [GHSA-c35r-vv88-685j](https://github.com/zammad/zammad/security/advisories/GHSA-c35r-vv88-685j)
- [GHSA-ccjp-rj44-j9v2](https://github.com/zammad/zammad/security/advisories/GHSA-ccjp-rj44-j9v2)
- [GHSA-hwmj-jrcp-hw9q](https://github.com/zammad/zammad/security/advisories/GHSA-hwmj-jrcp-hw9q)
- [GHSA-w3cx-rmmc-mvqv](https://github.com/zammad/zammad/security/advisories/GHSA-w3cx-rmmc-mvqv)
- [GHSA-rrhp-x4qc-9hwx](https://github.com/zammad/zammad/security/advisories/GHSA-rrhp-x4qc-9hwx)

This also fixes the update script, it did not update the `version` or the `pnpmDeps` hash, requiring manual intervention. It also didn't format the generated `gemset.nix`, now it does.

Unfortunately, automated updates will still fail until https://github.com/NixOS/nixpkgs-update/issues/527 is fixed.

### AI disclosure

Used Claude Code (Claude Opus 5.5) to help fix the update script.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/598102
base-commit: 4ba0457fb0172ff81cc6a389e35ab703d222d550
