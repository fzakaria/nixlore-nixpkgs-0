From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] earbuds: 0.1.9-unstable-2024-06-28 -> 0.2.0
Date: Mon, 22 Dec 2025 08:27:59 +0000
Message-ID: <473215.r3603108492@nixpkgs.nixlore.dev>
In-Reply-To: <473215@nixpkgs.nixlore.dev>
References: <473215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473215#pullrequestreview-3603108492
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR updates the earbuds package from an unstable snapshot (`0.1.9-unstable-2024-06-28`) to the stable release version `0.2.0`. The update includes removing a patch that is no longer needed, as the fix has been incorporated upstream.

**Key changes:**
- Version bumped to 0.2.0 (stable release)
- Source revision and hashes updated to match the new release
- Removed `fix-daemon.patch` as it's no longer necessary

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 1 comment.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/ea/earbuds/package.nix | Updated version to 0.2.0, updated source revision and hashes, removed patch reference |
| pkgs/by-name/ea/earbuds/fix-daemon.patch | Deleted patch file as the fix is now included upstream |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
