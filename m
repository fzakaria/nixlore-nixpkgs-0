From: "TadeasDitte" <TadeasDitte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] svetovit: init at 1.3.0
Date: Sun, 04 Oct 2026 22:42:39 +0000
Message-ID: <570306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570306
X-GitHub-Login: TadeasDitte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `svetovit`, a vulnerability scanner for CMS installs (WordPress, Joomla, Drupal, Laravel, PrestaShop) and host system packages. It's a client for a [Rozhanitsy](https://github.com/TadeasDitte/rozhanitsy) server. Homepage: https://github.com/TadeasDitte/svetovit. It's used in a web hosting environment to alert admins and customers when the CMS installs/system packages they run are on vulnerable versions.

I'm the upstream author. The project is about 3 months old; semver releases only started today with release-please, and earlier builds were tagged `build-<hash>`.

The first commit adds me to the maintainer list. The earlier [maintainer-only PR](https://github.com/NixOS/nixpkgs/pull/569787) was closed, so it's included here alongside the package, as requested.
## Things done

- Built on platform:
  - [X] x86_64-linux
  - [X] aarch64-linux
  - [X] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/570306
base-commit: 13faaecb52af4652bd1364521aeb363144db2d5e
