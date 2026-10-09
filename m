From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] telegram-desktop: 7.2.8 -> 7.2.9, _64gram: 1.2.8 -> 1.2.10
Date: Fri, 09 Oct 2026 10:15:55 +0000
Message-ID: <572081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572081
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR fixes CVE-2026-107181 in Telegram Desktop 7.2.8: https://nvd.nist.gov/vuln/detail/cve-2026-107181

Diff: https://github.com/telegramdesktop/tdesktop/compare/v7.2.8...v7.2.9

Changelog: https://github.com/telegramdesktop/tdesktop/releases/tag/v7.2.9

---

This PR fixes CVE-2026-107181 in 64Gram 1.2.8: https://nvd.nist.gov/vuln/detail/cve-2026-107181

- https://github.com/TDesktop-x64/tdesktop/blob/v1.2.8/Telegram/SourceFiles/core/sandbox.cpp#L362-L364
- https://github.com/TDesktop-x64/tdesktop/blob/v1.2.8/Telegram/SourceFiles/support/support_helper.cpp#L673-L751

Diff: https://github.com/TDesktop-x64/tdesktop/compare/v1.2.8...v1.2.10

Changelog: https://github.com/TDesktop-x64/tdesktop/releases/tag/v1.2.10

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/572081
base-commit: 83348c65cd850e32ad584b1aa3aefb2c6b3d9044
