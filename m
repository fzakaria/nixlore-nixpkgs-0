From: "vitorpavani" <vitorpavani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] brave-search-cli: init at 1.2.0
Date: Mon, 30 Mar 2026 13:59:06 +0000
Message-ID: <505010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505010
X-GitHub-Login: vitorpavani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adds `brave-search-cli` (`bx`), a zero-dependency, token-efficient CLI for the [Brave Search API](https://brave.com/search/api/), built for AI agents and LLMs.

- Language: Rust
- Binary: `bx`
- License: MPL-2.0
- Upstream: https://github.com/brave/brave-search-cli

## Checklist

- [x] package path fits guidelines (`pkgs/by-name/br/brave-search-cli/package.nix`)
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license (MPL-2.0)
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] `meta.mainProgram` is set (`bx`)
- [x] `nix-instantiate --eval -A brave-search-cli.name` evaluates cleanly
- [ ] package builds on x86_64-linux
- [ ] executables tested

---
GitHub: https://github.com/NixOS/nixpkgs/pull/505010
base-commit: 877c92aed14f7355d93280fc095eaae6072b7b62
