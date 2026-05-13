From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] yaziPlugins: update on 2026-05-13
Date: Wed, 13 May 2026 13:03:48 +0000
Message-ID: <519790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519790
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- clipboard: 0-unstable-2026-04-24 → 0-unstable-2026-05-10
  Compare: https://github.com/XYenon/clipboard.yazi/compare/d6fc53152a20aebad8dc6e2550940f7efe226838...68b506d9a9c2c5dde01a078a589520f551d05fe5
- lazygit: 0-unstable-2026-03-12 → 0-unstable-2026-05-02
  Compare: https://github.com/Lil-Dank/lazygit.yazi/compare/8c4086c813c5856ab9571ae9142ed7d40ed3211e...e73fd74c2af3300368b33da1cfbab6a8649a41a8
- split-tabs: 0-unstable-2026-04-13 → 0-unstable-2026-05-13
  Compare: https://github.com/terrakok/split-tabs.yazi/compare/6c0931840d764bffa0c38677b6a84e69928e283f...ca95efc94a3a62e6e58c741f60801c1a0ddba1a6
- sshfs: 2.0.0-unstable-2026-04-15 → 0-unstable-2026-05-11
  Compare: https://github.com/uhs-robert/sshfs.yazi/compare/7ba17a8c8498fca9f0a9c437704e74b56d96ed96...a8b8903c0da5a4febe91713108a9b0c8a2749475
- sudo: 0-unstable-2025-11-05 → 0-unstable-2026-05-07
  Compare: https://github.com/TD-Sky/sudo.yazi/compare/86205aa8044f10b02471be1087f3381bbadc967e...afd61cedbcd13c549c552766755645069561d28c
- toggle-pane: 25.5.31-unstable-2025-06-18 → 26.1.22-unstable-2026-05-07
  Compare: https://github.com/yazi-rs/plugins/compare/86d28e4fb4f25f36cc501b8cb0badb37a6b14263...4ffa48f33465c22cce48c5d506295a3eb27c1979
- yafg: 0-unstable-2026-01-10 → 0-unstable-2026-05-06
  Compare: https://github.com/XYenon/yafg.yazi/compare/dd03b133d6cd1ff92368360558da193517169f9e...e6ba85125bfa4e3a60ef28b70949299712103b2a

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/519790
base-commit: e7bc647eb579af060d0703917e6bd58f796e521b
