From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [Backport release-26.05] knope: 0.22.4 -> 0.23.2
Date: Fri, 23 Oct 2026 01:21:35 +0000
Message-ID: <577609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577609
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


The "breaking change" in the first commit is not likely to break anyone (it makes a variable name reserved, and it wouldn't have really worked to use the variable beforehand).

The third commit contains the security fix.

- **knope: 0.22.4 -> 0.23.0**
  Changelog: https://github.com/knope-dev/knope/blob/knope/v0.23.0/CHANGELOG.md
  (cherry picked from commit 6e37eb9217999c44f35ba2b7d8e61d0fa43e5097)

- **knope: 0.23.0 -> 0.23.1**
  Changelog: https://github.com/knope-dev/knope/blob/knope/v0.23.1/CHANGELOG.md
  (cherry picked from commit 40c9d9ac7ed419bdfc5ee0881cdfab8d771183fa)

- **knope: 0.23.1 -> 0.23.2**
  Changelog: https://github.com/knope-dev/knope/blob/knope/v0.23.2/CHANGELOG.md
  (cherry picked from commit 9031fec260e1ad9e534d6e5b5c572d57cca81e79)

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577609
base-commit: 932e20e65ee54ffe26e31d9cb1601bce8e3f48e5
