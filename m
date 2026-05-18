From: "remix7531" <remix7531@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] rocq-mcp: init at 0.2.1-unstable-2026-05-06; python3Packages.pytanque: init at 0.2.
Date: Mon, 18 May 2026 11:20:17 +0000
Message-ID: <521543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521543
X-GitHub-Login: remix7531
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds two new packages enabling the Rocq MCP toolchain:

- `python3Packages.pytanque` (0.2.2) — Python client for the Petanque JSON-RPC interface to coq-lsp. Upstream: https://github.com/LLM4Rocq/pytanque
- `rocq-mcp` — MCP (Model Context Protocol) server for Rocq/Coq proof development, built on FastMCP. Upstream: https://github.com/LLM4Rocq/rocq-mcp. Pinned to `main` (0.2.1) since 0.2.1 is unreleased upstream but is the first version requiring `fastmcp >= 3.1` and `psutil`, both now available in nixpkgs.

This was previously blocked on `fastmcp` 3 landing in nixpkgs; with `fastmcp` 3.2.3 in tree, both packages now build.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/521543
base-commit: de16d87143cf271a0022cfcdb09e6aa36f30c5e1
