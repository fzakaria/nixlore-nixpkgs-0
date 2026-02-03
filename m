From: "Macbucheron1" <Macbucheron1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pacu: 1.6.0 -> 1.6.1
Date: Tue, 03 Feb 2026 14:56:49 +0000
Message-ID: <486580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486580
X-GitHub-Login: Macbucheron1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates `pacu` from 1.6.0 to 1.6.1.

Changelog: https://github.com/RhinoSecurityLabs/pacu/releases/tag/v1.6.1

This update keeps `doCheck` enabled. Some upstream tests are disabled because they rely on the pre-moto-v5 service-specific mocks (e.g. `moto.mock_s3`), which were removed in moto >= 5 and replaced by `mock_aws`. The affected tests are tracked via `disabledTests` with an explanatory comment.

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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.

  Commands run:
  - `nix build -L .#pacu`
  - `./result/bin/pacu --help`

- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/486580
base-commit: 247f5e5a254e2e2e29c7196377d3fb97c65ddfc7
