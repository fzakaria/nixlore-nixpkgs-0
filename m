From: "guilhermeprokisch" <guilhermeprokisch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] see-cat: 0.9.2 -> 0.10.0
Date: Tue, 14 Jul 2026 12:37:49 +0000
Message-ID: <541785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541785
X-GitHub-Login: guilhermeprokisch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Updates `see-cat` from 0.9.2 to 0.10.0.

Upstream release: https://github.com/guilhermeprokisch/see/releases/tag/v0.10.0

Notable change in this release: YAML/TOML frontmatter is now rendered as a metadata header instead of being misparsed.

## Things done

- Built on platform(s)
  - [x] aarch64-darwin (`nix-build -A see-cat`, binary reports `see version 0.10.0`)
  - [ ] x86_64-linux
- [x] `version` and `cargoHash` updated (verified by a full build, not just fetch)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/541785
base-commit: 0e7aedb163d3771d3b14e754a0e3501fa03c0560
