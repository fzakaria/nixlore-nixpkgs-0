From: "albfsg" <albfsg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] valgrind: add albfsg as maintainer
Date: Sat, 25 Jul 2026 06:02:52 +0000
Message-ID: <545510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545510
X-GitHub-Login: albfsg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding myself as a maintainer of Valgrind. Learnt about this tool while contributing to CERN's ROOT upstream using NixOS and found this package was orphaned. I wanted to contribute to maintaining some package so I think this is a good opportunity.

Willing to dedicate my time to handle version bumps/triage/keep meta information updated.

Meta only change.

Don't have any aarch64 machine at the moment.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests]. <- Not applicable
  - [ ] [Package tests] at `passthru.tests`. <- Not applicable
  - [x] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality. <- `lib/tests`
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage]. <- meta only change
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
GitHub: https://github.com/NixOS/nixpkgs/pull/545510
base-commit: 8eb42e621f4b097374e3f96eb85399e5b0eeee2c
