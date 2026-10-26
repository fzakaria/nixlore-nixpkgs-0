From: "skowalak" <skowalak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] docker-buildx: 0.35.0 -> 0.38.1
Date: Mon, 26 Oct 2026 12:41:43 +0000
Message-ID: <579206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579206
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Superceedes #547213

Use finalAttrs instead of rec, add versionCheckHook, use tag instead of rev, remove redundant -s and -w ldflags, remove version.Package because it was setting the default value hardcoded inside buildx, move modified installPhase to postInstall hook, add passthru.updateScript.

Changelog: https://github.com/docker/buildx/releases/tag/v0.38.1
Changelog: https://github.com/docker/buildx/releases/tag/v0.38.0
Changelog: https://github.com/docker/buildx/releases/tag/v0.37.2
Changelog: https://github.com/docker/buildx/releases/tag/v0.37.1
Changelog: https://github.com/docker/buildx/releases/tag/v0.37.0
Changelog: https://github.com/docker/buildx/releases/tag/v0.36.1
Changelog: https://github.com/docker/buildx/releases/tag/v0.36.0
Diff: https://github.com/docker/buildx/compare/v0.35.0...v0.38.1

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/579206
base-commit: 9e623438e420bf30670e0bd59754fbc975dc86b8
