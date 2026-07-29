From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] python3Packages.pylance: 8.0.0 -> 9.0.0
Date: Wed, 29 Jul 2026 14:03:54 +0000
Message-ID: <547095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547095
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **python3Packages.lance-namespace-urllib3-client: 0.8.6 -> 0.9.0** ([Diff](https://github.com/lancedb/lance-namespace/compare/v0.8.6...v0.9.0), [Changelog](https://github.com/lancedb/lance-namespace/releases/tag/v0.9.0))
- **python3Packages.lance-namespace: 0.8.6 -> 0.9.0** ([Diff](https://github.com/lancedb/lance-namespace/compare/v0.8.6...v0.9.0), [Changelog](https://github.com/lancedb/lance-namespace/releases/tag/v0.9.0))
- **python3Packages.pylance: fix build**
- **python3Packages.lancedb: fix build**
- **python3Packages.pylance: 8.0.0 -> 9.0.0** ([Diff](https://github.com/lancedb/lance/compare/v8.0.0...v9.0.0), [Changelog](https://github.com/lancedb/lance/releases/tag/v9.0.0))
- **python3Packages.lancedb: 0.32.0 -> 0.36.0** ([Diff](https://github.com/lancedb/lancedb/compare/python-v0.32.0...python-v0.36.0), [Changelog](https://github.com/lancedb/lancedb/releases/tag/python-v0.36.0))
- **python3Packages.cel-python: init at 0.5.0**
- **python3Packages.crewai-core: init at 1.15.10**
- **python3Packages.crewai-cli: init at 1.15.10**
- **python3Packages.crewai: 1.14.4 -> 1.15.10** ([Diff](https://github.com/crewAIInc/crewAI/compare/1.14.4...1.15.10), [Changelog](https://github.com/crewAIInc/crewAI/releases/tag/1.15.10))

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
GitHub: https://github.com/NixOS/nixpkgs/pull/547095
base-commit: 954b07bada92c7a4427f53bee0a4d3667ce0ae24
