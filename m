From: "Dichgrem" <Dichgrem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wleave: 0.6.2 -> 0.7.1
Date: Tue, 17 Mar 2026 11:45:58 +0000
Message-ID: <500705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500705
X-GitHub-Login: Dichgrem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

- Update wleave from 0.6.2 to 0.7.1
- Disable man page generation due to upstream scdoc syntax errors (invalid indentation and literal block formatting), which currently causes build failures

Upstream repository: https://github.com/AMNatty/wleave

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/500705
base-commit: cee3d0e8724e2c160dfb6df85ca83447b81620bc
