From: "conao3" <conao3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cosense-cli: init at 1.10.0
Date: Fri, 17 Jul 2026 05:58:54 +0000
Message-ID: <542818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542818
X-GitHub-Login: conao3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Add [cosense-cli](https://github.com/helpfeel/cosense-cli), a CLI tool for reading, searching, and editing [Cosense](https://cosen.se/) (formerly Scrapbox) pages. It is designed for use as an Agent Skill for AI assistants.

Built with `buildNpmPackage` using Node.js 24 (as required by the upstream `engines` field).

## Things done

- [x] Built on `aarch64-darwin`
- [x] `nix-build -A cosense-cli` succeeds
- [x] Version check passes (`cosense --version` outputs `cosense v1.10.0`)
- [x] Added myself (`conao3`) to `maintainers/maintainer-list.nix`
- [x] Set up `nix-update-script` for automated updates

---
GitHub: https://github.com/NixOS/nixpkgs/pull/542818
base-commit: 1fe1b88117f024fe680cd799294173acd2754992
