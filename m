From: "robertjakub" <robertjakub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] graylog-6.3: init at 6.3.10
Date: Sat, 14 Mar 2026 16:47:04 +0000
Message-ID: <499866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499866
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add Graylog 6.3 with its current version 6.3.10.

Changes are described in the [changelog](https://go2docs.graylog.org/current/changelogs/changelog.html#Graylog6310).

Additionally, breaking changes are summarized in the:

- [migration guide to 6.1](https://go2docs.graylog.org/current/upgrading_graylog/upgrade_to_graylog_6.1.htm)
- [migration guide to 6.2](https://go2docs.graylog.org/current/upgrading_graylog/upgrade_to_graylog_6.2.htm)
- [migration guide to 6.3](https://go2docs.graylog.org/current/upgrading_graylog/upgrade_to_graylog_6.3.htm)

graylog-6.0 and graylog-6.1 is already EOL and are removed as part of this PR.

fixed: test module, introduced pkgs.graylog as alias to current version.

CC: @bbenno @eetwas

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [X] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [X] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [X] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/499866
base-commit: 5d215b7c3ddd224a102455961798af11e0d7279b
