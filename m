From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] python3Packages.pylance: 11.0.0 -> 12.0.0
Date: Thu, 17 Sep 2026 21:19:07 +0000
Message-ID: <564346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564346
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **python3Packages.lance-namespace-urllib3-client: 0.11.1 -> 0.13.0** ([Diff](https://github.com/lancedb/lance-namespace/compare/v0.11.1...v0.13.0), [Changelog](https://github.com/lancedb/lance-namespace/releases/tag/v0.13.0))
- **python3Packages.lance-namespace: 0.11.1 -> 0.13.0** ([Diff](https://github.com/lancedb/lance-namespace/compare/v0.11.1...v0.13.0), [Changelog](https://github.com/lancedb/lance-namespace/releases/tag/v0.13.0))
- **python3Packages.pylance: 11.0.0 -> 12.0.0** ([Diff](https://github.com/lancedb/lance/compare/v11.0.0...v12.0.0), [Changelog](https://github.com/lancedb/lance/releases/tag/v12.0.0))
- **python3Packages.lancedb: 0.37.1 -> 0.39.0** ([Diff](https://github.com/lancedb/lancedb/compare/v0.37.1...v0.39.0), [Changelog](https://github.com/lancedb/lancedb/releases/tag/v0.39.0))

cc @natsukium

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/564346
base-commit: f5733a291af3fe49013b565d9899dd8be603640e
