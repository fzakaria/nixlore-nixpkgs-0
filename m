From: "lmandrelli" <lmandrelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] python3Packages.py-tree-sitter-spthy, python3Packages.batch-tamarin: init at 1.2.1, 0.2.5
Date: Fri, 01 Aug 2025 10:58:25 +0000
Message-ID: <430083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430083
X-GitHub-Login: lmandrelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add py-tree-sitter-spthy: Tree-sitter parser for Spthy language (Tamarin Prover)
Add batch-tamarin: Python wrapper for Tamarin Prover with JSON configuration

py-tree-sitter-spthy provides Tree-sitter parsing capabilities for the Spthy security protocol specification language used by the Tamarin Prover. batch-tamarin is a Python wrapper that simplifies running Tamarin Prover with JSON configuration files and batch processing capabilities.

These packages work together as batch-tamarin depends on py-tree-sitter-spthy for parsing Spthy protocol files.

Links:
- py-tree-sitter-spthy: https://github.com/lmandrelli/py-tree-sitter-spthy
- batch-tamarin: https://github.com/tamarin-prover/batch-tamarin
- PyPI: https://pypi.org/project/py-tree-sitter-spthy/ and https://pypi.org/project/batch-tamarin/

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

## nixpkgs-review Results
```
--------- Report for 'aarch64-darwin' ---------
8 packages built:
python312Packages.batch-tamarin python312Packages.batch-tamarin.dist python312Packages.py-tree-sitter-spthy python312Packages.py-tree-sitter-spthy.dist python313Packages.batch-tamarin python313Packages.batch-tamarin.dist python313Packages.py-tree-sitter-spthy python313Packages.py-tree-sitter-spthy.dist

4 packages added:
python312Packages.batch-tamarin (init at 0.2.5) python312Packages.py-tree-sitter-spthy (init at 1.2.1) python313Packages.batch-tamarin (init at 0.2.5) python313Packages.py-tree-sitter-spthy (init at 1.2.1)
```

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/430083
base-commit: 5f4f85bb00a5c180646fa39b194a617388ff03ae
