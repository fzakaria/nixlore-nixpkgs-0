From: "FatngatirBilek" <FatngatirBilek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] _9router: 0.5.119 -> 0.5.128
Date: Mon, 07 Dec 2026 06:58:57 +0000
Message-ID: <598636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598636
X-GitHub-Login: FatngatirBilek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update `_9router` from 0.5.119 to 0.5.128.

Changelog: https://github.com/decolua/9router/releases/tag/v0.5.128

The vendored `package-lock.json` is regenerated as well. Upstream's `package.json` now requires `node-forge@^1.4.3`, while the old lockfile pinned 1.4.0, so the build failed in the sandbox with `ENOTCACHED` for `node-forge`. The new lockfile pins 1.4.4 and `npmDepsHash` is updated accordingly. It was generated with `npm install --package-lock-only --ignore-scripts` after dropping `devDependencies`, mirroring what `postPatch` does. This is also why `nix-update` alone is not enough for this bump.

Also adds myself as a maintainer (separate commits for the maintainer-list entry and the package).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/598636
base-commit: 587abf58e21687b84d0eb178d9eac506eb1c99b5
