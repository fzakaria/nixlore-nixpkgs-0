From: "Gustlik501" <Gustlik501@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] spacetimedb: 1.12.0 -> 2.0.1
Date: Wed, 25 Feb 2026 13:08:54 +0000
Message-ID: <494021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494021
X-GitHub-Login: Gustlik501
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Major update: `spacetimedb` `1.12.0`  -> `2.0.1` (upstream 2.0 includes breaking changes; see upgrade guide.)

Upgrade guide: https://spacetimedb.com/docs/upgrade/
Release: https://github.com/clockworklabs/SpacetimeDB/releases/tag/v2.0.1
Diff: https://github.com/clockworklabs/SpacetimeDB/compare/v1.12.0...v2.0.1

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
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/494021
base-commit: bc00e2eac2c9b5038a630118a9ba9f36d866eeb0
