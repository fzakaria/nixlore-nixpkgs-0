From: "imkarrer" <imkarrer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.pymarc: init at 5.4.1
Date: Thu, 05 Nov 2026 19:14:26 +0000
Message-ID: <583748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583748
X-GitHub-Login: imkarrer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[pymarc](https://gitlab.com/pymarc/pymarc) reads, writes and modifies MARC bibliographic records, the format library catalogs export. It decodes the older MARC-8 encoding as well as UTF-8. It is pure Python with no runtime dependencies. I use it in a school library app packaged with Flox, which needs it from nixpkgs.

Built from the upstream `v5.4.1` tag, which declares its license as the SPDX expression `BSD-2-Clause` ([pymarc!230](https://gitlab.com/pymarc/pymarc/-/merge_requests/230)). `nixpkgs-review` on aarch64-darwin built `python313Packages.pymarc` and `python314Packages.pymarc`, and all 174 upstream tests pass with `pytestCheckHook`. The one warning is upstream's own test of a record with a bad subfield code.

This PR was written with the help of Claude Code (Claude Opus 5.5), disclosed in each commit's `Assisted-by:` trailer per the automation/AI policy. I reviewed the expression and the commits, and built and tested the package myself before submitting.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/583748
base-commit: cbff80e12d89c1ed5cc84d9af744c0fdab68ba54
