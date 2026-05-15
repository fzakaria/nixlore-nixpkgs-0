From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] opencode: 1.14.48 -> 1.15.3
Date: Fri, 15 May 2026 13:53:20 +0000
Message-ID: <520459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520459
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://github.com/anomalyco/opencode/releases/tag/v1.15.3
- https://github.com/anomalyco/opencode/releases/tag/v1.15.2
- https://github.com/anomalyco/opencode/releases/tag/v1.15.1
- https://github.com/anomalyco/opencode/releases/tag/v1.15.0
- https://github.com/anomalyco/opencode/releases/tag/v1.14.51
- https://github.com/anomalyco/opencode/releases/tag/v1.14.50
- https://github.com/anomalyco/opencode/releases/tag/v1.14.49

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests).
  - [ ] [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests) at `passthru.tests`.
  - [ ] Tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test) for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR (launched async, results will post as comment). See [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage).
- [x] Tested basic functionality of all binary files (version verified).
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other READMEs.

## Disclaimer on Darwin

- The Darwin fix is AI generated: `OpenCode + DeepSeek-v4-Flash`
- I claim no Darwin expertise. Just don't blame me. =D

---
GitHub: https://github.com/NixOS/nixpkgs/pull/520459
base-commit: 612b5c80d334443d2dedea9de9c8fe2236b415a6
