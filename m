From: "vksarchy" <vksarchy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] risp: init at 0.1.0
Date: Sat, 25 Jul 2026 11:12:57 +0000
Message-ID: <545571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545571
X-GitHub-Login: vksarchy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adds **risp** (Rapid Interactive Serial Presentation), a terminal RSVP speed reader for plain text, Markdown, Org, PDF, and EPUB.

- Upstream: https://github.com/vksarchy/risp
- Release: `v0.1.0`
- Similar in spirit to existing `speedread`, with multi-format support and a Rich TUI (WPM control, ETA, sentence context on pause)

## Things done

- Built on x86_64-linux: `nix-build -A risp` (from package expression)
- Ran `./result/bin/risp --help`
- `pythonImportsCheck` for `risp` / `risp.cli`
- Meta: MIT, `mainProgram = "risp"`, no personal maintainer entry yet (empty `maintainers`)

## Checklist

- [x] Package builds
- [x] `meta` fields set
- [x] Source pinned to tagged release with SRI hash
- [ ] ofborg / CI (to be filled by bots)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/545571
base-commit: 9bb5bf1ea8a0512d7fe14125d79da07d4bdf6fa0
