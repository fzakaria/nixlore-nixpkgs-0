From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] charles: fix desktop icons and mime integration
Date: Sun, 18 Jan 2026 05:59:22 +0000
Message-ID: <481233.r3675260265@nixpkgs.nixlore.dev>
In-Reply-To: <481233@nixpkgs.nixlore.dev>
References: <481233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481233#pullrequestreview-3675260265
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR fixes desktop icon issues for the Charles proxy application across different major versions. For Charles 5+, the desktop entry now uses the correct icon name 'charles-proxy5' matching upstream assets. For Charles 3, icons are now properly installed to standard XDG paths due to the source tarball's flat structure.

**Changes:**
- Introduced dynamic icon naming based on version (charles-proxy vs charles-proxy5)
- Updated desktop item to use the version-appropriate icon name
- Added conditional icon installation logic with manual placement for Charles 3.x and directory copy for newer versions

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
