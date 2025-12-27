From: "mse63" <mse63@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] keyd 2.5.0 -> 2.6.0
Date: Sat, 27 Dec 2025 04:05:17 +0000
Message-ID: <474495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474495
X-GitHub-Login: mse63
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changed source to version bump keyd 2.5.0 to 2.6.0
Adjusted service hardening to allow for syscalls used by keyd 2.6.0

## Things done
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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

Relevant Maintainers: @alfarelcynthesis

---
GitHub: https://github.com/NixOS/nixpkgs/pull/474495
base-commit: 6241034422df20ddb2d020f1ddb1294c896bdb5b
