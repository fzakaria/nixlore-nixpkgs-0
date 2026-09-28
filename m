From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/16] [26.05] matrix-continuwuity: mark as insecure, matrix-continuwuity_latest: init at 26.9.1
Date: Mon, 28 Sep 2026 08:07:33 +0000
Message-ID: <567772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567772
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **nixos/tests/matrix-continuwuity: refactor to mautrix library** https://github.com/NixOS/nixpkgs/pull/540449
- **nixos/tests/matrix-continuwuity: add bartoostveen as a maintainer** https://github.com/NixOS/nixpkgs/pull/540449
- **matrix-continuwuity_latest: init from matrix-continuwuity, matrix-continuwuity: mark as vulnerable**
- **matrix-continuwuity_latest: drop backports**
- **matrix-continuwuity_latest: 0.5.10 -> 26.6.1** https://github.com/NixOS/nixpkgs/pull/540449
- **matrix-continuwuity_latest: 26.6.1 -> 26.6.2** https://github.com/NixOS/nixpkgs/pull/541208
- **matrix-continuwuity_latest: 26.6.2 -> 26.7.1** https://github.com/NixOS/nixpkgs/pull/546426
- **matrix-continuwuity_latest: make rocksdb overridable** https://github.com/NixOS/nixpkgs/pull/542340
- **matrix-continuwuity_latest: 26.7.1 -> 26.7.2** https://github.com/NixOS/nixpkgs/pull/547486
- **nixos/tests/matrix-continuwuity: wrap sync filter in filter data class** https://github.com/NixOS/nixpkgs/pull/551640
- **matrix-continuwuity_latest: 26.7.2 -> 26.7.3** https://github.com/NixOS/nixpkgs/pull/551640
- **matrix-continuwuity_latest: 26.7.3 -> 26.8.1** https://github.com/NixOS/nixpkgs/pull/551640
- **matrix-continuwuity_latest: 26.8.1 -> 26.9.0** https://github.com/NixOS/nixpkgs/pull/564016
- **matrix-continuwuity_latest: 26.9.0 -> 26.9.1** https://github.com/NixOS/nixpkgs/pull/567722
- **nixos/tests/matrix-continuwuity: use matrix-continuwuity_latest**

Release notes: https://forgejo.ellis.link/continuwuation/continuwuity/releases/tag/v26.9.1
Changelog: https://forgejo.ellis.link/continuwuation/continuwuity/src/commit/v26.9.1/CHANGELOG.md
Diff: https://forgejo.ellis.link/continuwuation/continuwuity/compare/v0.5.10...v26.9.1

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/567772
base-commit: e452157684b3f6e862a07e1fe5204b84bddc2848
