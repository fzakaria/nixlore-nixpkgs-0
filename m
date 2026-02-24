From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] heaptrack: fix build with CMake 4 and Boost 1.89
Date: Tue, 24 Feb 2026 23:44:37 +0000
Message-ID: <493847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493847
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
commit 60050a1c3ed896612d1366c779f3db26d02067ec
Author: NAHO <90870942+trueNAHO@users.noreply.github.com>
Date:   2026-02-25 00:24:34 +0100

    heaptrack: fix build with CMake 4

    Link: https://github.com/NixOS/nixpkgs/issues/445447

 pkgs/by-name/he/heaptrack/cmake-minimum-required.patch | 10 ++++++++++
 pkgs/by-name/he/heaptrack/package.nix                  |  2 ++
 2 files changed, 12 insertions(+)

commit 1e6073cf9d25ba66b09527d847d31a50ddd29625
Author: NAHO <90870942+trueNAHO@users.noreply.github.com>
Date:   2026-02-25 00:25:11 +0100

    heaptrack: fix build with boost 1.89

 pkgs/by-name/he/heaptrack/boost-189.patch | 26 ++++++++++++++++++++++++++
 pkgs/by-name/he/heaptrack/package.nix     |  5 ++++-
 2 files changed, 30 insertions(+), 1 deletion(-)
```
CC: @Mrmaxmeier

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
GitHub: https://github.com/NixOS/nixpkgs/pull/493847
base-commit: 4d7e456a88d23cb2503669ed5217f564a33254bf
