From: "matanyall" <matanyall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] kustomize-lint: init at 1.0.0
Date: Mon, 29 Dec 2025 16:57:27 +0000
Message-ID: <475092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475092
X-GitHub-Login: matanyall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A linter for Kustomize configuration files that detects unreferenced files and validates that all referenced files exist.

Homepage: https://github.com/groq/kustomize-lint

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/475092
base-commit: fa165b72350729fb22fdcbeb942968ee79e51016
