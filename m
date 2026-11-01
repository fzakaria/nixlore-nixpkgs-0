From: "esclear" <esclear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pgmodeler: 1.2.3 -> 2.0.0
Date: Sun, 01 Nov 2026 00:34:30 +0000
Message-ID: <581604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581604
X-GitHub-Login: esclear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This updates `pgmodeler` to the [latest release, 2.0.0](https://github.com/nullptrlabs/pgmodeler/releases/tag/v2.0.0).

> pgModeler 2.0.0 is a major release and the direct successor to the 1.2.x series. The headline addition is multi-scene support, letting a single model split its canvas across multiple scenes so very large databases stay manageable to browse and edit. This cycle also brings a complete visual redesign of the application, a full translation of the interface into dozens of languages, initial PostgreSQL 18 support including temporal keys, and a substantial round of performance work targeting large models. Alongside the application itself, pgModeler now ships in two editions — Community and Plus — detailed below, with pgModeler Plus gaining a mature Git-based versioning workflow and an improved SSH tunnel plugin.

This is the community edition. I'm not sure whether that warrants renaming the package.

The repository has moved from [the pgmodeler organization](https://github.com/pgmodeler/) to [one under the name of their company](https://github.com/nullptrlabs/pgmodeler) (see [here](https://github.com/pgmodeler/)).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - x] Basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/581604
base-commit: 3a18c8bd3fbe564db8a4cd5a5a35a704d67e9bbc
