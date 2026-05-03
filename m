From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] etcd_3_{4,5,6}: update, cleanup
Date: Sun, 03 May 2026 20:14:52 +0000
Message-ID: <516214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516214
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **etcd\*: cleanup**
- **etcd_3_4: 3.4.42 -> 3.4.44**
- **etcd_3_5: 3.5.29 -> 3.5.30**
- **etcd_3_6: 3.6.10 -> 3.6.11**

Changelogs:

- https://github.com/etcd-io/etcd/blob/278b315b50ac48cb09a5e9878889f72a91d569c1/CHANGELOG/CHANGELOG-3.4.md#v3444-tbc
- https://github.com/etcd-io/etcd/blob/278b315b50ac48cb09a5e9878889f72a91d569c1/CHANGELOG/CHANGELOG-3.5.md#v3530-tbc
- https://github.com/etcd-io/etcd/blob/278b315b50ac48cb09a5e9878889f72a91d569c1/CHANGELOG/CHANGELOG-3.6.md#v3611-tbc

Figured I'd do it myself since r-ryantm didn't seem to get to it 😅

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/516214
base-commit: 3739624824515d91dee43429ef1690b1e25a2dd7
