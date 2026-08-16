From: "3w36zj6" <3w36zj6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] shiroa: init at 0.3.0
Date: Sun, 16 Aug 2026 16:47:11 +0000
Message-ID: <553373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553373
X-GitHub-Login: 3w36zj6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add [shiroa](https://github.com/Myriad-Dreamin/shiroa), a CLI tool for creating online books from Typst sources. This packages the latest stable upstream release, [`0.3.0`](https://github.com/Myriad-Dreamin/shiroa/releases/tag/v0.3.0).

Upstream stores required runtime web assets in the [`assets/artifacts`](https://github.com/Myriad-Dreamin/shiroa/tree/v0.3.0/assets) submodule. This submodule contains a WASM file and minified JavaScript used by the generated book output, so this package fetches submodules and declares `meta.sourceProvenance` accordingly.

The license list reflects the licenses documented in upstream's [`assets/artifacts/NOTICE`](https://github.com/Myriad-Dreamin/typst/blob/35d94050627eb6f515ec04c8e6eee666f8724563/NOTICE) file, as well as the bundled [mdBook theme license](https://github.com/Myriad-Dreamin/shiroa/blob/v0.3.0/themes/mdbook/LICENSE).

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
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/553373
base-commit: ab4c7668ed4f2c8f3567d79f4c359d837c33bfef
