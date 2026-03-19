From: "lvitaly" <lvitaly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: metals: ship metals-mcp alongside metals
Date: Thu, 19 Mar 2026 13:04:13 +0000
Message-ID: <501302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/501302
X-GitHub-Login: lvitaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Summary
Please add the `metals-mcp` executable to the existing `metals` package in nixpkgs so users can run the standalone Metals MCP server/tool directly from Nix, in addition to the standard Metals language server.

### Motivation / Use case
Metals now provides an MCP entrypoint (`metals-mcp`) for running the MCP server/tooling. Packaging it in nixpkgs would:
- let users install one package (`metals`) and get both `metals` and `metals-mcp`
- match upstream distribution expectations (a dedicated entrypoint)
- avoid manual jar/classpath invocation or custom wrappers downstream

### Notes / References
- [Metals v1.6.6 “Osmium” release notes](https://scalameta.org/metals/blog/2026/03/03/osmium#standalone-mcp-server) mention the standalone MCP server entrypoint.
- Homebrew’s `metals` formula also ships an MCP entrypoint (see [metals.rb](https://github.com/Homebrew/homebrew-core/blob/ba081d5ae070d9f9991b7ebfca89a380e492e9a8/Formula/m/metals.rb)).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/501302
