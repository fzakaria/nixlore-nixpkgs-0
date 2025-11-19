From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amule,amule-daemon,amule-gui,amule-web: refactor, migrate overrides
Date: Wed, 19 Nov 2025 16:00:31 +0000
Message-ID: <463221.r3483552607@nixpkgs.nixlore.dev>
In-Reply-To: <463221@nixpkgs.nixlore.dev>
References: <463221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463221#pullrequestreview-3483552607
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR refactors the amule package and its variants to follow modern Nixpkgs conventions by adopting the finalAttrs pattern, updating hash formats, and reorganizing package structure.

- Refactored main amule package to use finalAttrs pattern instead of rec
- Updated hash format from legacy sha256 to modern hash attribute
- Migrated amule variant packages (daemon, gui, web) to pkgs/by-name structure

### Reviewed Changes

Copilot reviewed 5 out of 5 changed files in this pull request and generated no comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removed amule variant definitions that are now in pkgs/by-name |
| pkgs/by-name/am/amule/package.nix | Refactored to use finalAttrs pattern, updated hash format, removed `with lib;` in meta |
| pkgs/by-name/am/amule-daemon/package.nix | New standalone package file for amule daemon variant |
| pkgs/by-name/am/amule-gui/package.nix | New standalone package file for amule GUI client variant |
| pkgs/by-name/am/amule-web/package.nix | New standalone package file for amule web interface variant |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
