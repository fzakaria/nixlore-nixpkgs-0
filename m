From: "junaidtitan" <junaidtitan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/14] cozempic: init at 1.7.1
Date: Thu, 16 Apr 2026 08:57:00 +0000
Message-ID: <510534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510534
X-GitHub-Login: junaidtitan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Initial packaging of [cozempic](https://github.com/Ruya-AI/cozempic) at version 1.7.1.

Cozempic is a CLI tool that prunes bloated Claude Code session JSONL files, protects multi-agent teams from context compaction, and monitors token usage via MCP tools. Widely used by Claude Code power users (~35k+ installs on PyPI + npm).

**Zero runtime dependencies** — Python stdlib only.

Also available via:
- PyPI: \`pip install cozempic\`
- npm: \`npm i -g cozempic\`
- Homebrew tap: \`brew install Ruya-AI/cozempic/cozempic\`

## Things done

- [x] For new packages, used \`pkgs/by-name\` directory structure (\`pkgs/by-name/co/cozempic/package.nix\`)
- [x] Added maintainer entry (\`junaidtitan\`) to \`maintainers/maintainer-list.nix\`
- [x] \`meta.license\` matches upstream (MIT), \`meta.mainProgram\` set, \`meta.platforms = all\`
- [x] \`pythonImportsCheck\` smoke-tests the module import
- [x] Same sdist is in production use via PyPI + Homebrew tap (verified working)

Package is pure Python with no platform-specific code, so ofborg should build cleanly on all platforms. Happy to iterate on feedback.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/510534
base-commit: b86751bc4085f48661017fa226dee99fab6c651b
