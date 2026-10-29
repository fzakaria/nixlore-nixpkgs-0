From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mercurial: 7.2.2 -> 7.2.4
Date: Thu, 29 Oct 2026 21:58:13 +0000
Message-ID: <580700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580700
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.mercurial-scm.org/relnotes/7.2

* Mercurial 7.2.4 (2026-08-11)
  * Fix the detection of peers with limited query size during discovery (9f732870676c)
  * rhg: include the path in purge's directory removal errors (94be520c5190)
  * verify: remove incorrect fncache branch in file index case (f43ea4a964e7)
  * update: fix status after a flag-only update of symlink into a file, in rust (a491512f1f79)
  * update: fix status after a flag-only update of a file into a symlink, in rust (5829e64543c3)
  * rust: respect umask for executable files during update (33bb83b15bdc)
* Mercurial 7.2.3 (2026-06-29)
  * Fix issue where files would appear modified even if clean (71e06e01d26b + 4d6df1ba8506)
  * Add documentation for narrow, shapes and shards (f6b4469fe4eb)
  * Fix a bug in the narrow patterns generation (baa13eff9ddc)
  * Fix empty paths case in narrowspec generation (ac9cfd305ccd)
  * Fix hgweb initialization issue (9ddd9c311109)
  * Upgrades to the test harness's resistance to slow CI runners

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/580700
base-commit: ee0d1b6ef5e5f3ce14796f65a31c7f5b3f843fd6
