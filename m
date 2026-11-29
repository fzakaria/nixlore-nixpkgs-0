From: "ChrisX101010" <ChrisX101010@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] mcp-server-*: 2.5.0 -> 2.6.0
Date: Sun, 29 Nov 2026 16:33:42 +0000
Message-ID: <595112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595112
X-GitHub-Login: ChrisX101010
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### MCP reference servers 2.6.0

- `mcp-server-fetch`
- `mcp-server-filesystem`
- `mcp-server-git`
- `mcp-server-memory`
- `mcp-server-sequential-thinking`
- `mcp-server-time`

[Upstream release](https://github.com/modelcontextprotocol/servers/releases/tag/v2.6.0)

Assisted-by: OpenAI Codex (GPT-6)

Updates the reference Git MCP server to 2026.11.27, which includes the upstream fix for GHSA-6663-fm5v-gqm5. Related to #592891.

The package built with Nix. The test suite reported 583 passed, 11 skipped, and 2 deselected. MCP initialization and tool listing succeeded. The separate git_status smoke test stopped because Git rejected the bind-mounted fixture ownership.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

[nixpkgs-review #595112](https://github.com/ChrisX101010/nixpkgs-review-gha/actions/runs/46289460705)

[nixpkgs-review #595112](https://github.com/ChrisX101010/nixpkgs-review-gha/actions/runs/46290687999)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/595112
base-commit: 1c942b75609bf52de11af237de71cab24e2dc5c3
