From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-style-search: init at version 1.1.0
Date: Sun, 11 Jan 2026 00:35:54 +0000
Message-ID: <478879.r3647329457@nixpkgs.nixlore.dev>
In-Reply-To: <478879@nixpkgs.nixlore.dev>
References: <478879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478879#pullrequestreview-3647329457
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR adds a new package `nix-style-search` to nixpkgs - a TUI (Terminal User Interface) command for searching Nix packages in a stylish, community-driven way. The package is written in Go and is built using the buildGoModule function.

**Changes:**
- Added new package definition for nix-style-search at version 1.1.0
- Registered the package in the top-level all-packages.nix

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 4 comments.

| File | Description |
| ---- | ----------- |
| pkgs/tools/misc/nix-style-search/default.nix | New package definition for the nix-style-search TUI tool, including source fetching from GitHub, Go module configuration, and package metadata |
| pkgs/top-level/all-packages.nix | Added reference to the new nix-style-search package to make it available in nixpkgs |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
