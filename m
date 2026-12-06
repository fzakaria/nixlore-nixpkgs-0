From: "f2k1de" <f2k1de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mariadb_1011: 10.11.19 -> 10.11.20, mariadb_114: 11.4.13 -> 11.4.14, mariadb_118: 11.8.9 -> 11.8.10
Date: Sun, 06 Dec 2026 16:46:35 +0000
Message-ID: <598367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598367
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://mariadb.com/docs/release-notes/community-server/11.8/11.8.10
https://mariadb.com/docs/release-notes/community-server/11.4/11.4.14
https://mariadb.com/docs/release-notes/community-server/10.11/10.11.20

Fixes:
https://github.com/advisories/GHSA-vfg6-xwhq-r5wh

https://github.com/advisories/GHSA-73rf-prrj-j4r3

https://github.com/advisories/GHSA-qwjf-xp92-x8h9

https://github.com/advisories/GHSA-76j3-x2q2-g8wr

https://github.com/advisories/GHSA-c466-8gqh-8mmc

https://github.com/advisories/GHSA-m942-vq33-2r23

https://github.com/advisories/GHSA-pwv9-2jx3-8439

https://github.com/advisories/GHSA-3qcj-wcg4-q42q

https://github.com/advisories/GHSA-rp84-83mx-3r2v

https://github.com/advisories/GHSA-8xcr-4rp6-66h4

https://github.com/advisories/GHSA-cjr6-4j87-wr9p

https://github.com/advisories/GHSA-jhj7-wcm7-8h5w

https://github.com/advisories/GHSA-vm32-j3w7-5rqh

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/598367
base-commit: e85e11ac7cfef1e2e4d3b87efb344f93650b4c48
