From: "Ansh-Sonkusare" <Ansh-Sonkusare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] compactc: add Compact - smart contract language for Midnight Network
Date: Sun, 10 May 2026 18:27:45 +0000
Message-ID: <518790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518790
X-GitHub-Login: Ansh-Sonkusare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Summary**: Add Compact compiler package - a smart contract language for the Midnight Network.
Compact is a smart contract language for the Midnight Network.
Generated from https://github.com/LFDT-Minokawa/compact

Packages:
- compactc: The compiler
- format-compact: Code formatter
- fixup-compact: Code fixup tool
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
- [ ] Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- [ ] NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/518790
base-commit: 549bd84d6279f9852cae6225e372cc67fb91a4c1
