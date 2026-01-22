From: "klowdo" <klowdo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] docker-mcp-gateway: init at v0.36.0
Date: Thu, 22 Jan 2026 15:23:01 +0000
Message-ID: <482712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482712
X-GitHub-Login: klowdo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

docker-mcp-gateway: init at v0.36.0

Adds the Docker MCP Gateway CLI plugin, which enables Docker to manage MCP (Model Context Protocol) servers. This tool acts as a gateway allowing AI applications to connect to external data sources and tools through the standardized MCP protocol.

The package provides both a Docker CLI plugin (`docker mcp`) and a standalone binary (`docker-mcp`), with support for:
- MCP server and client management
- Secret management and OAuth authentication flows
- Server catalog management
- Secure access to services through Docker containers

**Links:**
- Homepage: https://github.com/docker/mcp-gateway
- License: Apache 2.0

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
GitHub: https://github.com/NixOS/nixpkgs/pull/482712
base-commit: b1d06c70645bf9dabf25d0de0287cd1a34f00fea
