From: "abl030" <abl030@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pfsense-mcp: init at 1.0.0
Date: Mon, 09 Feb 2026 12:42:50 +0000
Message-ID: <488718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488718
X-GitHub-Login: abl030
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

[pfsense-mcp](https://github.com/abl030/pfsense-mcp) is an MCP (Model Context Protocol) server for the pfSense REST API v2. It provides **677 tools** covering firewall rules, NAT, VPN (IPsec, WireGuard, OpenVPN), services (DHCP, DNS, HAProxy, BIND, FreeRADIUS, ACME), routing, certificates, users, and diagnostics.

Auto-generated from the official pfSense OpenAPI spec. Designed for AI agents to manage pfSense firewalls via MCP-compatible clients (Claude Code, Claude Desktop, etc).

- **Homepage**: https://github.com/abl030/pfsense-mcp
- **License**: MIT
- **Upstream release**: https://github.com/abl030/pfsense-mcp/releases/tag/v1.0.0

## Build verification

Built and tested locally with `nix-build -A pfsense-mcp`. Binary runs successfully.

## Things done

- [x] Built on platform(s)
  - [x] x86_64-linux
- [x] Added myself to `maintainers/maintainer-list.nix`
- [x] Package builds from `pkgs/by-name/pf/pfsense-mcp/package.nix`
- [x] `meta.license` matches upstream (MIT)
- [x] `meta.mainProgram` set

🤖 Generated with [Claude Code](https://claude.com/claude-code)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/488718
base-commit: 4dadbbb8976a6f291c250f6546b55c2651238c2a
