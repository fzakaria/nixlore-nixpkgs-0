From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] [release-25.11] python3Packages.granian: 2.5.6 -> 2.7.4
Date: Wed, 13 May 2026 16:32:43 +0000
Message-ID: <519846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519846
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **python3Packages.granian: 2.5.6 -> 2.6.0**
- **python313Packages.granian: skip tests**
- **python3Packages.granian: 2.6.0 -> 2.6.1**
- **python3Packages.granian: 2.6.1 -> 2.7.2**
- **python3Packages.granian: 2.7.2 -> 2.7.4**

made with
```shell
git cherry-pick -x 03e8aabf24b7 # python3Packages.granian: 2.5.6 -> 2.6.0
git cherry-pick -x 2b0caf2b96aa # python313Packages.granian: skip tests
git cherry-pick -x 12fa7705bec1 # python3Packages.granian: 2.6.0 -> 2.6.1
git cherry-pick -x 9c14f16f36fa # python3Packages.granian: 2.6.1 -> 2.7.2
git cherry-pick -x e888dc4c3bd7 # python3Packages.granian: 2.7.2 -> 2.7.4
```
* closes https://github.com/NixOS/nixpkgs/issues/519715
* closes https://github.com/NixOS/nixpkgs/issues/519707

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
GitHub: https://github.com/NixOS/nixpkgs/pull/519846
base-commit: d2aa1f17f281ec5d776035f1fb8cd4989aa474b7
