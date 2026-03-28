From: "caverav" <caverav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] igf: init at 1.1.2
Date: Sat, 28 Mar 2026 01:09:29 +0000
Message-ID: <504271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504271
X-GitHub-Login: caverav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary
- add `frida-node-prebuilds` for the pinned Frida Node.js N-API bindings used by `igf`
- add `igf` 1.1.2, the Grapefruit dynamic instrumentation server for Frida-based mobile application analysis
- package the published npm release because it ships the built CLI and web assets that are absent from the upstream `v1.1.2` tag
- build `r2hermes-wasm` and `better-sqlite3` locally, while sourcing the matching upstream Frida bindings from the reusable helper package

Homepage: https://github.com/ChiChou/grapefruit
npm package: https://www.npmjs.com/package/igf
Upstream release: https://github.com/ChiChou/grapefruit/releases/tag/v1.1.2

## Notes for reviewers
- `igf` intentionally ships both `frida` (17.x) and `frida16` (16.x) because upstream supports runtime selection between them and older targets still commonly require Frida 16 compatibility

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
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

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/504271
base-commit: 93d838e4bac0b7336b6e2bff72581c6e1a987d5d
