From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.kanagawa: 0-unstable-2025-12-17 -> 0-unstable-2026-01-29
Date: Thu, 29 Jan 2026 17:29:55 +0000
Message-ID: <485092.r3724104042@nixpkgs.nixlore.dev>
In-Reply-To: <485092@nixpkgs.nixlore.dev>
References: <485092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485092#pullrequestreview-3724104042
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR renames the tmux plugin `kanagawa` to `ukiyo` following an upstream repository rename, and updates it to the latest version from January 29, 2026.

**Changes:**
- Renamed `tmuxPlugins.kanagawa` to `tmuxPlugins.ukiyo` with updated repository references
- Updated plugin version from `0-unstable-2025-12-17` to `0-unstable-2026-01-29`
- Added backward compatibility alias that throws an informative error message

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/misc/tmux-plugins/default.nix | Renamed plugin definition from kanagawa to ukiyo, updated repository URL, version, revision hash, and metadata |
| pkgs/top-level/aliases.nix | Added alias for backward compatibility to inform users of the rename |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
