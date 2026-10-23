From: "jjba23" <jjba23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] maak: init at 0.12.2
Date: Fri, 23 Oct 2026 12:33:39 +0000
Message-ID: <577832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577832
X-GitHub-Login: jjba23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Maak is a command runner and control plane for projects in the spirit of GNU
Make, using Guile Scheme to define your tasks. This adds the CLI and its
library, with shell completions and the manual page.

The version is byte-compiled at build time and the launcher is wrapped with the
interpreter and core utilities it shells out to.

Supersedes #577365, which was closed and can no longer be reopened because the
branch was force-pushed for the 0.12.1 release upstream.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
- [x] Tested, as applicable:
  `nix-build -A maak` builds and its `installCheckPhase` runs `maak --version`,
  which reports `maak 0.12.1`.
- [ ] Tested compilation of all packages that depend on this change using
  `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md)

🤖 Generated with [ECA](https://eca.dev) (deepseek/deepseek-flash)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/577832
base-commit: 5bf952fccbf90bf4c2711c8536f47a4347ddb28a
