From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] python3Packages.docling-core: 2.73.0 -> 2.90.0
Date: Tue, 04 Aug 2026 09:36:23 +0000
Message-ID: <549079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549079
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **python3Packages.doclang: init at 0.7.3**
- **python3Packages.docling-core: 2.73.0 -> 2.90.0** ([Diff](https://github.com/docling-project/docling-core/compare/v2.73.0...v2.90.0), [Changelog](https://github.com/docling-project/docling-core/blob/v2.90.0/CHANGELOG.md))
- **python3Packages.deepsearch-toolkit: cleanup, disable tests**
- **python3Packages.docling-slim: init at 2.118.0**
- **python3Packages.docling: 2.69.1 -> 2.118.0** ([Diff](https://github.com/docling-project/docling/compare/v2.69.1...v2.118.0), [Changelog](https://github.com/docling-project/docling/blob/v2.118.0/CHANGELOG.md))
- **python3Packages.docling-parse: 5.0.0 -> 7.8.1** ([Diff](https://github.com/docling-project/docling-parse/compare/v5.0.0...v7.8.1), [Changelog](https://github.com/docling-project/docling-parse/blob/v7.8.1/CHANGELOG.md))
- **python3Packages.docling-ibm-models: 3.13.2 -> 3.13.3** ([Diff](https://github.com/docling-project/docling-ibm-models/compare/v3.13.2...v3.13.3), [Changelog](https://github.com/docling-project/docling-ibm-models/blob/v3.13.3/CHANGELOG.md))
- **python3Packages.rapidocr: 3.8.1 -> 3.9.2** ([Diff](https://github.com/RapidAI/RapidOCR/compare/v3.8.1...v3.9.2), [Changelog](https://github.com/RapidAI/RapidOCR/releases/tag/v3.9.2))
- **python3Packages.docling-jobkit: 1.8.1 -> 3.2.0** ([Diff](https://github.com/docling-project/docling-jobkit/compare/v1.8.1...v3.2.0), [Changelog](https://github.com/docling-project/docling-jobkit/blob/v3.2.0/CHANGELOG.md)])
- **python3Packages.docling-serve: 1.10.0 -> 1.29.0** ([Diff](https://github.com/docling-project/docling-serve/compare/v1.10.0...v1.29.0), [Changelog](https://github.com/docling-project/docling-serve/blob/v1.29.0/CHANGELOG.md))
- **python3Packages.azure-ai-vision-imageanalysis: switch to correct version, fix build**
- **owocr: enable __structuredAttrs, add meta attributes**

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
GitHub: https://github.com/NixOS/nixpkgs/pull/549079
base-commit: ae3f0ce1f1010f21cb989bf1a645977c8b760c4d
