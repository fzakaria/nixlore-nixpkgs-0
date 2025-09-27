From: "4JX" <4JX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ckb-next: 0.6.2 -> 0.6.2-unstable-2025-09-25; Switch to Qt6
Date: Sat, 27 Sep 2025 15:26:14 +0000
Message-ID: <446679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446679
X-GitHub-Login: 4JX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `ckb-next` to build with Qt6, release pending. Ignores that it technically can still build with Qt5 given a few tweaks.

Fixes #444209 which is caused by #443745. `dbusmenu-qt5` is [only used on the Qt5 variant of the app](https://github.com/ckb-next/ckb-next/blob/4bf942dba5e73c2778ef797b6b8dd6b0239aca9a/src/gui/CMakeLists.txt#L336-L346) (as per the name implies).

Qt6 building is available since `0.6.1`, but there's a few fixes that [haven't made it](https://github.com/ckb-next/ckb-next/commit/1ce29099e3f79269f43b6e09003eff2dbece8048) [to a release tag yet](https://github.com/ckb-next/ckb-next/commit/8566997efabd67c7f7f31b0caa4f8cd1d29252f6).

https://github.com/user-attachments/assets/ebd03fdb-8f83-4603-b9ae-8dffe6b94c1d

## Things done

- Built on platform:
  - [X] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/446679
base-commit: 3245ab4b7e400dd8526941dbf0401e2755b5c53b
