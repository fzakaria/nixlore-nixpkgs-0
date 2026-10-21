From: "cashewna" <cashewna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fluxer-bin: init at 2026.1120.163638
Date: Wed, 21 Oct 2026 15:50:07 +0000
Message-ID: <576896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576896
X-GitHub-Login: cashewna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages the Fluxer desktop app (stable channel) as `fluxer-bin`.

Fluxer is a free and open source, self-hostable chat platform with messaging,
voice, video and communities: https://fluxer.app

Upstream's Linux desktop build links against a custom-patched Electron 44.4.1
(a VA-API fix, enforced by `fluxer_desktop/scripts/custom-electron.cjs`), so a
source build would mean rebuilding Chromium; the earlier source attempt
(#497870) was closed by its author as unmaintainable. This wraps the upstream
AppImage instead, and installs the desktop entry and hicolor icons.

Stable counterpart of #552820 (`fluxer-canary-bin`); supersedes the
version-stale #490554 (`fluxer-bin: init at 0.0.8`).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/576896
base-commit: 3455b84f35fcdec4f698bb0d44d3a4813b8c583d
