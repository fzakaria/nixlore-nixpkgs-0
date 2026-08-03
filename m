From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] huggingface: update
Date: Mon, 03 Aug 2026 22:47:14 +0000
Message-ID: <548960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548960
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

- **python3Packages.tokenizers: 0.22.2 -> 0.23.1** ([Diff](https://github.com/huggingface/tokenizers/compare/v0.22.2...v0.23.1), [Changelog](https://github.com/huggingface/tokenizers/releases/tag/v0.23.1))
- **python3Packages.sentence-transformers: 5.7.0 -> 6.0.0** ([Diff](https://github.com/huggingface/sentence-transformers/compare/v5.7.0...v6.0.0), [Changelog](https://github.com/huggingface/sentence-transformers/releases/tag/v6.0.0))
- **python3Packages.huggingface-hub: 1.27.0 -> 1.28.0** ([Diff](https://github.com/huggingface/huggingface_hub/compare/v1.27.0...v1.28.0), [Changelog](https://github.com/huggingface/huggingface_hub/releases/tag/v1.28.0))
- **python3Packages.transformers: 5.15.0 -> 5.16.1** ([Diff](https://github.com/huggingface/transformers/compare/v5.15.0...v5.16.1), [Changelog](https://github.com/huggingface/transformers/releases/tag/v5.16.1))

---

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/548960
base-commit: 1cc54f3923e94820b57529f5a1b7f30d1f8bcb2b
