From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] warpgate: 0.30.6 -> 0.32.0
Date: Wed, 09 Dec 2026 12:40:10 +0000
Message-ID: <599812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599812
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog : https://github.com/warp-tech/warpgate/releases/tag/v0.32.0
Diff : https://github.com/warp-tech/warpgate/compare/v0.30.6...v0.32.0

CVE :

- [GHSA-crrq-jm9w-rv67](https://github.com/warp-tech/warpgate/security/advisories/GHSA-crrq-jm9w-rv67)
- [GHSA-rjg6-g84c-6286](https://github.com/warp-tech/warpgate/security/advisories/GHSA-rjg6-g84c-6286)
- [GHSA-44c9-68w4-qf5j](https://github.com/warp-tech/warpgate/security/advisories/GHSA-44c9-68w4-qf5j)
- [GHSA-vv28-4wq5-g7q8](https://github.com/warp-tech/warpgate/security/advisories/GHSA-vv28-4wq5-g7q8)
- [GHSA-fpvw-5j34-323q](https://github.com/warp-tech/warpgate/security/advisories/GHSA-fpvw-5j34-323q)
- [GHSA-6g78-qqp6-mhcv](https://github.com/warp-tech/warpgate/security/advisories/GHSA-6g78-qqp6-mhcv)
- [GHSA-687f-c4c8-7hh9](https://github.com/warp-tech/warpgate/security/advisories/GHSA-687f-c4c8-7hh9)
- [GHSA-jw77-g2vh-4p4r](https://github.com/warp-tech/warpgate/security/advisories/GHSA-jw77-g2vh-4p4r)
- [GHSA-q59c-j6jj-x756](https://github.com/warp-tech/warpgate/security/advisories/GHSA-q59c-j6jj-x756)
- [GHSA-r86f-pgmf-4c7f](https://github.com/warp-tech/warpgate/security/advisories/GHSA-r86f-pgmf-4c7f)
- [GHSA-9c2p-c9r6-j5xx](https://github.com/warp-tech/warpgate/security/advisories/GHSA-9c2p-c9r6-j5xx)
- [GHSA-893j-96w5-q4g7](https://github.com/warp-tech/warpgate/security/advisories/GHSA-893j-96w5-q4g7)
- [GHSA-vpgp-pg4v-f9m3](https://github.com/warp-tech/warpgate/security/advisories/GHSA-vpgp-pg4v-f9m3)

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
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/599812
base-commit: 71801d2271913b0eaa3f964a1e481122459d3a04
