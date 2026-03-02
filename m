From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openrct2: 0.4.31 -> 0.5.0, add update script
Date: Mon, 02 Mar 2026 14:29:00 +0000
Message-ID: <495854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495854
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Bumped to latest tag 0.5.0
- Renamed openmsx as that has now changed
- Added an update script now that the assets are loaded from an external JSON. We can now use r-ryantm for updates! See: https://github.com/OpenRCT2/OpenRCT2/commit/37545dfd5eb5fa3215b32e07abf7e63165df154e
- Modified asset detection
- Modernized with sourceProvenance, versionCheckHook, and mainProgram. Added a longDescription.

I am not in love with the update script. Any suggestions for elegance are greatly appreciated. I will change it for the next release to look at the previous tag's assets.json--might be able to clean up a lot. I used other update.sh's in the tree, but I'm really unsure what is a 'best practice' setup for a custom update script.

Changelogs:

 - https://github.com/OpenRCT2/OpenRCT2/releases/tag/v0.5.0
 - https://github.com/OpenRCT2/OpenRCT2/releases/tag/v0.4.32

Diff: https://github.com/OpenRCT2/OpenRCT2/compare/v0.4.31...v0.5.0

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
GitHub: https://github.com/NixOS/nixpkgs/pull/495854
base-commit: 5c6966bdd57fe30e8d7c9db0290543700969bcff
