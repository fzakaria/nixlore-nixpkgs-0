From: "Aietes" <Aietes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] smux: 0.4.0 -> 0.6.0
Date: Wed, 15 Jul 2026 14:46:01 +0000
Message-ID: <542258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542258
X-GitHub-Login: Aietes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version bump for smux, following its 0.5.0 release.

Release notes: https://github.com/Aietes/smux/releases/tag/v0.6.0

Highlights: safer initialization with overwrite protection and rollback, cleanup of incomplete tmux sessions after layout failures, explicit clone destinations via --dir, duplicate project-path validation, structured package.json dependency detection, and hardened picker temporary files and record encoding.

No nixpkgs packaging changes are needed beyond the version and fixed-output hashes. The existing postInstall continues to generate and install the full man-page set and zsh completion, and the wrapper continues to provide tmux, fzf, and zoxide.

## Things done

- Built on platform(s)
  - [x] aarch64-darwin
- [x] All package tests passed during the nixpkgs build (181 tests)
- [x] Ran the installed binary and verified smux 0.5.0
- [x] Verified section 1 and section 5 man pages, zsh completion, and runtime PATH wrapper
- [x] nixpkgs-review wip reports one impacted package and builds smux successfully
- [x] nixfmt passes on the changed file
- [x] Fits CONTRIBUTING.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/542258
base-commit: 70733892764cfe91e02adb119cf812a16e3b4c80
