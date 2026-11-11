From: "JS-CodeGamer" <JS-CodeGamer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] python3Packages.genguardx: init at 2026.11.11
Date: Wed, 11 Nov 2026 09:57:40 +0000
Message-ID: <586658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586658
X-GitHub-Login: JS-CodeGamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `python3Packages.genguardx`, the Python SDK and `ggx` command line for the GenGuardX AI governance platform (https://genguardx.ai). Also adds me (`js-codegamer`) to the maintainer list, in its own commit.

- Built from the PyPI wheel: the upstream source repository isn't public.
- `pythonRelaxDeps = [ "duckdb" ]`: the release pins `duckdb>=2,<3`, and nixpkgs has 1.5.5. The import check and `ggx --version` pass with 1.5.5.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [x] Tested, as applicable: `pythonImportsCheck` and `ggx --version` (the wheel ships no tests).
- [x] Ran `nix-build` against this branch's nixpkgs commit: `python3.14-genguardx-2026.11.11` builds.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/586658
base-commit: beb47986f4b16b54c0bfd80029fd234beb480816
