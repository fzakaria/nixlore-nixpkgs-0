From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] taskjuggler: 3.8.1 -> 3.8.4, fix net-imap vulnerabilty
Date: Fri, 14 Aug 2026 20:28:29 +0000
Message-ID: <552761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552761
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pull request updates the `gemset.nix` file for the `taskjuggler` package, primarily upgrading several Ruby gem dependencies to newer versions and adding new dependencies. These changes help ensure compatibility with upstream gems, improve stability, and add required features.

**Dependency upgrades:**

* Upgraded several core gems to newer versions, including `taskjuggler` (0.3.0), `bigdecimal` (4.1.2), `date` (3.5.1), `logger` (1.7.0), `mail` (2.9.1), `net-protocol` (0.6.6), `tmail` (1.2.7.1), `tins` (1.56.0), `timeout` (0.6.1), `term-ansicolor` (1.11.3), and `webrick` (1.9.2). [[1]](diffhunk://#diff-299c43ee7aa90bc166eeeae49f93478624be4211e12eeec12b41da7330c9c6a7L7-R90) [[2]](diffhunk://#diff-299c43ee7aa90bc166eeeae49f93478624be4211e12eeec12b41da7330c9c6a7L53-R103) [[3]](diffhunk://#diff-299c43ee7aa90bc166eeeae49f93478624be4211e12eeec12b41da7330c9c6a7L77-R137) [[4]](diffhunk://#diff-299c43ee7aa90bc166eeeae49f93478624be4211e12eeec12b41da7330c9c6a7R270-R337)

**New dependencies added:**

* Added several new gems: `drb`, `erb`, `io-console`, `irb`, `logger`, `mize`, `pp`, `prettyprint`, `prism`, `rbs`, `rdoc`, `readline`, `reline`, and `tsort`. These are primarily Ruby standard library gems that are now shipped as gems and required by other dependencies. [[1]](diffhunk://#diff-299c43ee7aa90bc166eeeae49f93478624be4211e12eeec12b41da7330c9c6a7L7-R90) [[2]](diffhunk://#diff-299c43ee7aa90bc166eeeae49f93478624be4211e12eeec12b41da7330c9c6a7R115-R124) [[3]](diffhunk://#diff-299c43ee7aa90bc166eeeae49f93478624be4211e12eeec12b41da7330c9c6a7R172-R255) [[4]](diffhunk://#diff-299c43ee7aa90bc166eeeae49f93478624be4211e12eeec12b41da7330c9c6a7R270-R337)

**Dependency tree updates:**

* Updated dependencies for several gems to include the new gems where required (e.g., `mail` now depends on `logger`, `tins` now depends on `irb`, `mize`, and `readline`). [[1]](diffhunk://#diff-299c43ee7aa90bc166eeeae49f93478624be4211e12eeec12b41da7330c9c6a7L7-R90) [[2]](diffhunk://#diff-299c43ee7aa90bc166eeeae49f93478624be4211e12eeec12b41da7330c9c6a7R270-R337)

These updates keep the package in sync with the latest Ruby ecosystem changes and ensure it builds and runs with current gem versions.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/552761
base-commit: e70eae3f2fc6b94ef353d320d378d36fe17a4b01
