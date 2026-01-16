From: "jamesbrink" <jamesbrink@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] mcp-deadmansnitch: init at 1.0.1
Date: Fri, 16 Jan 2026 16:38:52 +0000
Message-ID: <480749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480749
X-GitHub-Login: jamesbrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

Add mcp-deadmansnitch, an MCP (Model Context Protocol) server for Dead Man's Snitch cron job monitoring.

- **Version**: 1.0.1
- **License**: MIT
- **Homepage**: https://github.com/jamesbrink/mcp-deadmansnitch

### Features
- Monitor cron jobs and scheduled tasks via Dead Man's Snitch API
- Integrates with MCP-compatible AI assistants (Claude, etc.)
- Built on FastMCP framework

## Test plan

- [x] `nix-build -A mcp-deadmansnitch` succeeds
- [x] Binary runs: `./result/bin/mcp-deadmansnitch` starts MCP server
- [x] 118 unit tests pass
- [x] `pythonImportsCheck` passes
- [x] Code formatted with `nix fmt`

## Notes

- Includes new maintainer entry (jamesbrink) in first commit per contributing guidelines
- Integration tests disabled as they require `DEADMANSNITCH_API_KEY`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/480749
base-commit: fc676f83681b90c1108e3f7db4f1dc8494251e51
