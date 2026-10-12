From: "MatheusBrunheroto" <MatheusBrunheroto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] gorace: init at 1.0.0
Date: Mon, 12 Oct 2026 03:22:02 +0000
Message-ID: <573055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573055
X-GitHub-Login: MatheusBrunheroto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description

Adds `gorace`, a small CLI for HTTP race condition testing, written in Go.

- Upstream: https://github.com/MatheusBrunheroto/gorace (GPL-3.0-or-later)
- First release: `v1.0.0`
- Single static binary (`CGO_ENABLED=0`), no runtime dependencies.

Placed under `pkgs/by-name/go/gorace/`. I am the upstream author and added myself to the maintainer list.

## Things done

- Built on platform(s): x86_64-linux via `nix-build -A gorace`.
- `installCheckPhase` runs `gorace --help` and greps the man-style header.
- Ran `nixfmt-rfc-style` on the package file.
- Meta fields set: `description`, `homepage`, `license` (gpl3Plus), `mainProgram`, `maintainers`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/573055
base-commit: bd32d225171657e764c052a7c09f91679c4d0195
