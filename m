From: "7karni" <7karni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mindustry: 152.2 -> 153, fix `buildPhase`
Date: Wed, 03 Dec 2025 18:58:35 +0000
Message-ID: <467556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467556
X-GitHub-Login: 7karni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes https://github.com/NixOS/nixpkgs/issues/465190

[Changelog](https://github.com/Anuken/Mindustry/releases/tag/v153)

### Commit 1: version 152.2 -> 153
- [x] updates semver and hashes
- [x] updates gradle deps

### Commit 2: fixes native lib installation for v153
- [x] excludes Android and Windows in `jnigenBuild` to end build errors
- [x] adds/updates source paths for copying [`arc-core`](https://github.com/Anuken/Arc/blob/52269919b2644144eef5e4bb948b465d36f58d19/arc-core/build.gradle#L175C1-L179C10), `backend-sdl`, [`freetype`](https://github.com/Anuken/Arc/blob/master/extensions/freetype/build.gradle) and [`filedialog`](https://github.com/Anuken/Arc/blob/master/extensions/filedialogs/build.gradle) native libs from during `buildPhase` based on upstream `gradle.build` paths (linked)

https://github.com/user-attachments/assets/6ceb40e1-2e31-4861-87a3-c6330e9a3016
https://github.com/user-attachments/assets/10d8b381-d050-4689-b3d4-170660352ead

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/467556
base-commit: 88e304b5c7edacf5dea0598c10be396b7205128a
