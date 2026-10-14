From: "marcinrogacki" <marcinrogacki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bashly: 1.4.0 -> 2.0.0
Date: Wed, 14 Oct 2026 09:21:42 +0000
Message-ID: <573950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573950
X-GitHub-Login: marcinrogacki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Bashly [2.0.0](https://github.com/bashly-framework/bashly/releases/tag/v2.0.0)

Bashly 2.0 is mostly backward compatible. Review the settings changes and shell completion migration steps below before regenerating your application.

## Migration guide

https://bashly.dev/upgrading-to-bashly-2.0/

## New version changes :
* Completions system is changed https://bashly.dev/advanced/bash-completion
* Rename [settings.enable_bash3_bouncer](https://1-4-0.bashly-book.pages.dev/usage/settings/#enable_bash3_bouncer) to [enable_bash_version_bouncer](https://bashly.dev/usage/settings/#enable_bash_version_bouncer)
* Delete [watch_evented](https://1-4-0.bashly-book.pages.dev/usage/settings/#watch_evented). Evented file watching is no longer supported; Bashly now uses polling.
* Ruby deps: replaces `listen` with `watchly`, drops `completely` and `lp`

## Nix package
Updated homepage to https://github.com/bashly-framework/bashly.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/573950
base-commit: 243dd8d7ed5a61bb43fdc529d5ae568776935320
