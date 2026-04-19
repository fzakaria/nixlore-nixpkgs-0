From: "tiptenbrink" <tiptenbrink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fnox: init at 1.20.0
Date: Sun, 19 Apr 2026 17:02:03 +0000
Message-ID: <511494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511494
X-GitHub-Login: tiptenbrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds `fnox` to nixpkgs. [`fnox`](https://github.com/jdx/fnox) is a tool developed by the author of `mise` (jdx) that allows safely accessing and storing secrets (both in the cloud and locally and in Git) and use them from the terminal. Linux-only for now.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
    - Added simple version test. Also the build runs the cargo tests I believe.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
    - I'm already using it locally!
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
    - As far as I'm aware it follows the guidelines, sorry if I missed anything!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/511494
base-commit: 4367441274c44cd66548fec9c29e2b551bfe8f08
