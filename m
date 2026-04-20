From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ircd-hybrid: 8.2.46 -> 8.2.47
Date: Mon, 20 Apr 2026 05:11:16 +0000
Message-ID: <511641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511641
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to 8.2.47

From changelog:
Noteworthy changes in version 8.2.47 (2025-04-04)
The general::max_away_length configuration directive has been added, allowing
servers to specify the maximum length of a AWAY message that the server will
accept from a client.
The general::disable_dns configuration directive has been added, allowing
servers to disable DNS lookups
K-lines, D-lines, X-lines, and RESVs are no longer stored in binary database format.
These entries are now stored in JSON format using libjansson.
The general::ident_timeout configuration directive has been added, allowing
servers to specify how long to wait for Ident replies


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
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/511641
base-commit: 7911ee5c8ba4ad014ef2ded216773cb650f499c5
