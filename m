From: "dialga-cmd" <dialga-cmd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] lucidgrasp: init at 1.3.0
Date: Wed, 07 Oct 2026 08:41:08 +0000
Message-ID: <571218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571218
X-GitHub-Login: dialga-cmd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [LucidGrasp](https://github.com/dialga-cmd/LucidGrasp), a high-performance image search engine written in C++17 with Qt6 and OpenCV. It matches images by structural patterns, colour distributions and keypoint features (ORB), and ships a bundled self-test (`--selftest`) that exercises all matching, library and cache paths.

- New package under the by-name structure: `pkgs/by-name/lu/lucidgrasp`, version 1.2.3, source from the `v1.2.3` tag with a verified SRI hash.
- Adds the `dialga-cmd` maintainer entry referencing the GitHub account that maintains the project.
- Uses `qt6.wrapQtAppsHook` for Qt runtime plugin/library paths and `opencv4` for the vision backend.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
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
- [ ] Follows the [automation/AI policy].

Note on the automation/AI policy checkbox: an early commit in the upstream project history carried a `Co-Authored-By: Claude Code <noreply@anthropic.com>` trailer on a specification file (`lucidgrasp.spec`). That contribution did not help the project and was immediately superseded — the next commit rewrote the exact same block manually ("build fixed"), and that earlier change is not present in this package build. No automated tooling was used for any commit in this pull request (which only adds `package.nix` and the maintainer entry), which is why this box is left unchecked rather than ticked.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/571218
base-commit: 0225b14392f4bda433ef2d9cc8cad3d144cf93f7
