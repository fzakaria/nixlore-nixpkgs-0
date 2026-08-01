From: "antoineco" <antoineco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] tuigreet: 0.9.1 -> 0.11.0, switch to GitHub org
Date: Sat, 01 Aug 2026 18:44:25 +0000
Message-ID: <548163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548163
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:newspaper: `tuigreet` has a new home: https://github.com/tuigreet/
The project's owner recently created it to enable more contributors to maintain the project.

This PR bumps the version to the latest release under the new org.

I would additionally like to volunteer as a maintainer, together with @NotAShelf (on their request).

Outdated description

tuigreet's maintainer seems to have abandoned his project. The last commit was about [2 years ago](https://github.com/apognu/tuigreet/commit/2aeca1b63dec977fc4e2ac6f97432386bedbc546), and many contributions (bug fixes, etc.) have been left unanswered for just as long.

Users have taken notice and been patient. I believe it is now time to move forward with @NotAShelf's fork, who has been putting in tremendous work over the past 6 months reviewing and merging patches, and greatly improving the status of the project overall.

For reference, Arch Linux is likely to switch to this fork in the near future as well:
- https://github.com/apognu/tuigreet/issues/185#issuecomment-5046282938
- [archlinux/packaging/packages/greetd-tuigreet#1](https://gitlab.archlinux.org/archlinux/packaging/packages/greetd-tuigreet/-/work_items/1#note_512981)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/548163
base-commit: 5692c65e7249562b7d7e608c2615a52037e4ebca
