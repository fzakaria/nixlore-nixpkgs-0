From: "medv" <medv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] phase-cli: 1.20.0 -> 1.21.2
Date: Wed, 21 Jan 2026 04:44:43 +0000
Message-ID: <482169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482169
X-GitHub-Login: medv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


- Fixed [broken build](https://nixpkgs-update-logs.nix-community.org/phase-cli/2026-01-18.log) due to missing runtime python dependency `botocore` added upstream in [1.21.0](https://github.com/phasehq/cli/commit/c13c6af70a6cb98b7fca31b0fb1b622d81a1baa4)
- Updated `phase-cli` from last successfully built `1.20.0` to `1.21.2`
- Did not have quick access to `nixpkgs-review` flow, done manually to unblock other work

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
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/482169
base-commit: 2c26d080fe06ba10d8b30639f778d29320a465fb
