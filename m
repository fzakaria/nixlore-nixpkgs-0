From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] middledrag: init at 1.4.2.4
Date: Thu, 08 Jan 2026 03:35:28 +0000
Message-ID: <477963.r3637534824@nixpkgs.nixlore.dev>
In-Reply-To: <477963@nixpkgs.nixlore.dev>
References: <477963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477963#pullrequestreview-3637534824
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR adds a new package for `middledrag`, version 1.3.8.2, a macOS menu bar utility that enables three-finger trackpad gestures for middle-click and drag operations. The package uses pre-built, notarized installer packages (`.pkg`) from the GitHub releases and includes the addition of a new maintainer to the maintainer list.

**Key changes:**
- New package definition for middledrag using stdenvNoCC with pre-built binaries
- Addition of a new maintainer entry with GPG key

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/mi/middledrag/package.nix | New package definition for middledrag, extracting and installing from a pre-built .pkg file |
| maintainers/maintainer-list.nix | Added new maintainer entry "nullpointerdepressivedisorder" with name, GitHub details, and GPG key fingerprint |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
