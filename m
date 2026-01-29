From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] yaziPlugins: update on 2026-01-28; yaziPlugins.githead: init at 0-unstable-2026-01-26
Date: Thu, 29 Jan 2026 20:52:05 +0000
Message-ID: <485132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485132
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done
- dupes: 0-unstable-2025-10-23 → 0-unstable-2026-01-29
  Compare: https://github.com/Mshnwq/dupes.yazi/compare/18a9395d38f42e406805b92834154fc7ad15a7b8...1edf7a406410d5d18b4fbda7b3540e35ab3ad5d6
- git: 25.12.29-unstable-2026-01-02 → 25.12.29-unstable-2026-01-26
  Compare: https://github.com/yazi-rs/plugins/compare/03cdd4b5b15341b3c0d0f4c850d633fadd05a45f...e07bf41442a7f6fdd003069f380e1ae469a86211
- mediainfo: 25.5.31-unstable-2026-01-24 → 25.5.31-unstable-2026-01-27
  Compare: https://github.com/boydaihungst/mediainfo.yazi/compare/ae2a1f18feb55ea9148032ce247109f2303ddbfd...dc61636816e3f44bacacd6f2936f2588980d75fe
- mount: 25.12.29-unstable-2025-12-29 → 25.12.29-unstable-2026-01-26
  Compare: https://github.com/yazi-rs/plugins/compare/517619af126f25f3da096ff156ce46b561b54be3...0c95a0dac882e652f70c6fbc79655658c0cb6e74

Adding githead since `yatline-githead` has been acting up lately and slow to respond to PRs.
https://github.com/llanosrocas/githead.yazi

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
GitHub: https://github.com/NixOS/nixpkgs/pull/485132
base-commit: 80a18658b880a7a4351d32b2fc71261e2f23cf34
