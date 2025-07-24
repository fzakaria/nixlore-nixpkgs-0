From: "Tom94" <Tom94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] tev: 1.29 -> 2.5.2
Date: Thu, 24 Jul 2025 12:16:47 +0000
Message-ID: <428032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428032
X-GitHub-Login: Tom94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated [tev](https://github.com/tom94/tev) from version 1.29 to version 2.5.2

Upstream changelogs:
- https://github.com/Tom94/tev/releases/tag/v2.0
- https://github.com/Tom94/tev/releases/tag/v2.1
- https://github.com/Tom94/tev/releases/tag/v2.2
- https://github.com/Tom94/tev/releases/tag/v2.3
- https://github.com/Tom94/tev/releases/tag/v2.3.2
- https://github.com/Tom94/tev/releases/tag/v2.4.0
- https://github.com/Tom94/tev/releases/tag/v2.4.1
- https://github.com/Tom94/tev/releases/tag/v2.5.0
- https://github.com/Tom94/tev/releases/tag/v2.5.1
- https://github.com/Tom94/tev/releases/tag/v2.5.2

Other changes to `tev/package.nix` in this PR:
- Unbroke nix-darwin.
- Updated metadata. Most notably, the license changed from BSD 3-Clause to GPLv3 with the major version bump of 1.X to 2.X.
- Upstream recently added Wayland support, so added necessary dependencies.
- Removed several annoying dependencies and requirement to wrap app.

Also added myself as the maintainer of this package. I'm the author of tev and am happy to commit to updating the nixos and nix-darwin package in sync with future releases.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/428032
base-commit: 89b0b78192fb042c62275fb0595d83115bbd0838
