From: "srinitude" <srinitude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] webular: init at 0.3.2
Date: Thu, 29 Oct 2026 00:40:59 +0000
Message-ID: <580314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580314
X-GitHub-Login: srinitude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds webular, a universal web research CLI (https://github.com/srinitude/webular, Apache-2.0), and adds its author as maintainer.

Replaces #580276, which was closed. The package is the same, with one fix: the derivation sets `strictDeps = true` and `__structuredAttrs = true`.

The package installs the release's prebuilt executable (a Bun single-file build), so it sets `sourceProvenance` to `binaryNativeCode` and `dontStrip` (stripping drops the embedded payload). Hashes match the release's SHA256SUMS: https://github.com/srinitude/webular/releases/tag/v0.3.2

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on the change. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.

Not built locally; relying on CI for the first build.

AI tools helped prepare this package and PR; I reviewed the result.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/580314
base-commit: d598c1a334d02d8f5584c97c07207012d9c0f277
