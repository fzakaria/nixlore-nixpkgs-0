From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] heroic{,-unwrapped}: 2.20.1 -> 2.21.0; heroic-unwrapped.legendary: 0.20.42 -> 0.20.43
Date: Wed, 22 Apr 2026 22:25:42 +0000
Message-ID: <512565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512565
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher/releases/tag/v2.21.0
Diff: https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher/compare/v2.20.1...v2.21.0

## Things done

- Bumped heroic and legendary to latest

Some notes:
- As far as I've tested, no lost or broken functionality. Some minor log messages, but doesn't seem to affect anything:
```
(node:278245) [DEP0180] DeprecationWarning: fs.Stats constructor is deprecated.
(Use `electron --trace-deprecation ...` to show where the warning was created)
(17:20:39) [WARNING]: [Backend]:         Failed to register protocol with OS.
```
- Other components [did not receive updates](https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher/blob/38d09ff2f34dab121a73adf97f1d209e29e60f3f/meta/downloadHelperBinaries.ts#L17)
- Unpinned Electron as there is no version for [v41.1.1](https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher/pull/5467). The nixpkgs Electron is newer than this, so please report any issues.
- New 'fullscreen mode' looks great!

https://github.com/user-attachments/assets/7a1c03cb-ab58-4257-960c-7c32d25d8b24

If I missed anything, please let me know.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/512565
base-commit: a241b3a8e353a04731155882439f934f6d4d4455
