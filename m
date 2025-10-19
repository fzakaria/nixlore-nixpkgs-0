From: "Sander-Mirck" <Sander-Mirck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] comodoro: 0.0.10 -> 0.1.2
Date: Sun, 19 Oct 2025 14:25:15 +0000
Message-ID: <453548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453548
X-GitHub-Login: Sander-Mirck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Updated `comodoro` from **0.0.10 → 0.1.2**.  
- Switched `postInstall` to use the new `manual` subcommand for man page generation (upstream changed from `man`).  
- Fixed build failure by re‑enabling upstream default features (needed for new hook support).  
- Restricted to Linux platforms: on Darwin, 0.1.x introduces `mac-notification-sys`, which fails in the Nix sandbox.  

- Upstream changelog: https://github.com/soywod/comodoro/blob/v0.1.2/CHANGELOG.md  
- Homepage: https://github.com/pimalaya/comodoro  

---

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
GitHub: https://github.com/NixOS/nixpkgs/pull/453548
base-commit: 4ddeceab5fcae02c96054beb39d7107988b5bb84
