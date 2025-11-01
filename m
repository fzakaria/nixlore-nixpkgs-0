From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/games/doom-ports: migrate to by-name
Date: Sat, 01 Nov 2025 01:45:41 +0000
Message-ID: <457411.r3406728856@nixpkgs.nixlore.dev>
In-Reply-To: <457411@nixpkgs.nixlore.dev>
References: <457411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457411#pullrequestreview-3406728856
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR migrates Doom-related game packages from the old `pkgs/games/doom-ports` directory structure to the new `pkgs/by-name` directory structure. This migration follows Nixpkgs' organizational conventions for package placement.

- Moved zandronum, fmodex, and enyo-launcher packages to by-name structure
- Created a separate zandronum-server package that overrides zandronum
- Added custom sqlite derivation for zandronum's build requirements

### Reviewed Changes

Copilot reviewed 2 out of 7 changed files in this pull request and generated no comments.

Show a summary per file
| File | Description |
| ---- | ----------- |
| pkgs/top-level/all-packages.nix | Removed old package definitions that are now auto-discovered via by-name |
| pkgs/by-name/za/zandronum/package.nix | Main zandronum package with support for client and server builds |
| pkgs/by-name/za/zandronum/sqlite.nix | Custom sqlite derivation for zandronum build |
| pkgs/by-name/za/zandronum/zan_configure_impurity.patch | Patch to prevent cmake from downloading sqlite |
| pkgs/by-name/za/zandronum-server/package.nix | Server-only variant of zandronum |
| pkgs/by-name/fm/fmodex/package.nix | Audio library required by zandronum |
| pkgs/by-name/en/enyo-launcher/package.nix | Doom engine frontend launcher |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
