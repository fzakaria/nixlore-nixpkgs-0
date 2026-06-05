From: "grunisaurus" <grunisaurus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] logseq: update to electron_41 because 39 is marked as insecure
Date: Fri, 05 Jun 2026 16:08:36 +0000
Message-ID: <528486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528486
X-GitHub-Login: grunisaurus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

update electron from 39 to 41

Update the Electron dependency used by the logseq package to version 41. 
This is required because electron_39 has been marked as insecure in nixpkgs.

See: https://github.com/NixOS/nixpkgs/commit/4e2f3b4904cb4f51b86405b3daff33a53f485ca3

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
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/528486
base-commit: 98f31c6d3260969076ab231936392669b62750d3
