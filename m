From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] oscar: 1.6.1 -> 1.7.0
Date: Sat, 31 Jan 2026 16:20:50 +0000
Message-ID: <485661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485661
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/CrimsonNape/OSCAR-code/-/compare/v1.6.1...v1.7.0
https://gitlab.com/CrimsonNape/OSCAR-code/-/releases/1.7.0

From the homepage:
```
 Changes and fixes in OSCAR v1.7.0
Portions of OSCAR are © 2019-2025 by The OSCAR Team

    [fix] Crash when importing into a new profile
    [fix] Import dialog button error
    [fix] Import Dialog: Better support for existing directory
    [fix] Change "Passive" to "Permissive" label in Steady Breathing preference settings
    [fix] Fix crash when importing into a new profile
    [fix] OSCAR crash when using a pop-out graph
    [added] Qt version number to the installation filename for future updates
    [added] Qt6 build directives for All Platforms
    [added] Support documentation for building with Qt6
    [added] Support for the vREM CPAP
    [added] Support for the BMC CPAP
    [updated] OSCAR building documentation for all supported OS platforms
    [updated] Wellue POD-2 code improvements
    [updated] Improvement of Steady Breathing
    [updated] Update to Chinese.zh_TW.ts
    [updated] Update to Polski.pl.ts
    [updated] Update to Deutsch.de.ts by Steffen Reitz
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/485661
base-commit: 90570ac3c67d6d795384423eaaa882baba4daeef
