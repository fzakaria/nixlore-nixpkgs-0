From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [25.05] wireshark: 4.4.7 -> 4.4.12
Date: Sun, 07 Dec 2025 22:05:54 +0000
Message-ID: <468806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468806
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-13674, CVE-2025-13499, CVE-2025-13945, CVE-2025-13946, CVE-2025-9817 and CVE-2025-11626.

https://www.wireshark.org/security/wnpa-sec-2025-05.html
https://www.wireshark.org/security/wnpa-sec-2025-06.html
https://www.wireshark.org/security/wnpa-sec-2025-07.html
https://www.wireshark.org/security/wnpa-sec-2025-08.html
https://www.wireshark.org/security/wnpa-sec-2025-03.html
https://www.wireshark.org/security/wnpa-sec-2025-04.html

https://www.wireshark.org/docs/relnotes/wireshark-4.4.8
https://www.wireshark.org/docs/relnotes/wireshark-4.4.9
https://www.wireshark.org/docs/relnotes/wireshark-4.4.10
https://www.wireshark.org/docs/relnotes/wireshark-4.4.11
https://www.wireshark.org/docs/relnotes/wireshark-4.4.12

Not-cherry-picked-because: unstable is using 4.6.x branch.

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

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 468806`
Commit: `994493dd51d9d5babd837114b058d75a4911e485`

---
### `x86_64-linux`

  :white_check_mark: 24 packages built:

- compactor
- dbmonster
- hfinger
- hfinger.dist
- ostinato
- python312Packages.dissect-cobaltstrike
- python312Packages.dissect-cobaltstrike.dist
- python312Packages.manuf
- python312Packages.manuf.dist
- python312Packages.pyshark
- python312Packages.pyshark.dist
- python313Packages.dissect-cobaltstrike
- python313Packages.dissect-cobaltstrike.dist
- python313Packages.manuf
- python313Packages.manuf.dist
- python313Packages.pyshark
- python313Packages.pyshark.dist
- termshark
- tshark (wireshark-cli)
- tshark.dev (wireshark-cli.dev)
- wifite2
- wifite2.dist
- wireshark (wireshark-qt)
- wireshark.dev (wireshark-qt.dev)

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/468806
base-commit: 875a6ee9e533ca31f03cb5d0ee809f006204a4d9
