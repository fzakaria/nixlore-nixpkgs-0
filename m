From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencode: 1.1.59 -> 1.1.65
Date: Fri, 13 Feb 2026 10:26:12 +0000
Message-ID: <490052.r3796468505@nixpkgs.nixlore.dev>
In-Reply-To: <490052@nixpkgs.nixlore.dev>
References: <490052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490052#pullrequestreview-3796468505
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This pull request updates the `opencode` package from version 1.1.59 to 1.1.65 and adds a new maintainer. The update includes all necessary hash updates for the source, node modules (for both Darwin and Linux platforms), and the Rust cargo dependencies for the desktop variant.

**Changes:**
- Updated opencode CLI tool from version 1.1.59 to 1.1.65 with corresponding hash updates
- Updated opencode-desktop cargo dependencies hash
- Added DuskyElf as a new maintainer for the opencode package

### Reviewed changes

Copilot reviewed 3 out of 3 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/op/opencode/package.nix | Version bump to 1.1.65, updated source hash, node_modules hashes for Darwin and Linux, and added DuskyElf as maintainer |
| pkgs/by-name/op/opencode-desktop/package.nix | Updated cargoHash to match the new version's Rust dependencies |
| maintainers/maintainer-list.nix | Added DuskyElf maintainer entry with GitHub handle and ID |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
