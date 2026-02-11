From: "pedrobrantes" <pedrobrantes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] mcp-gateway: init at 1.2.0
Date: Wed, 11 Feb 2026 01:50:05 +0000
Message-ID: <489276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489276
X-GitHub-Login: pedrobrantes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

init mcp-gateway at 1.2.0

This PR introduces `mcp-gateway` (by Lasso Security), a security-first gateway for the Model Context Protocol (MCP).

It also adds the following necessary dependencies:
- `python3Packages.xetrack` (0.4.3): Lightweight experiment tracking.
- `python3Packages.presidio-analyzer` (2.2.360): PII detection.
- `python3Packages.presidio-anonymizer` (2.2.360): PII anonymization.
- `en_core_web_lg` (SpaCy model): Exposed globally in `python-packages.nix` to support Presidio's default configuration.

The gateway comes with optional dependencies (`presidio`, `xetrack`) enabled by default to provide a complete "batteries-included" experience for security and tracing.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/489276
base-commit: 5bc0e6a8a2fd3878d77a9083f3f0a76d0614ef39
