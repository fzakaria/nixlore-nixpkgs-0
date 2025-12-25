From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] torcs: 1.3.7 -> 1.3.8
Date: Thu, 25 Dec 2025 19:52:02 +0000
Message-ID: <474183.r3612517593@nixpkgs.nixlore.dev>
In-Reply-To: <474183@nixpkgs.nixlore.dev>
References: <474183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474183#pullrequestreview-3612517593
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR updates the TORCS racing game package from version 1.3.7 to 1.3.8, removes obsolete Debian patches that are no longer needed for the new version, and adds a new maintainer to the package.

- Updated TORCS from version 1.3.7 to 1.3.8
- Removed four Debian patches that are no longer necessary for building the new version
- Added format hardening disable to work around legacy code issue in texmapper tool
- Added pixel-87 as a maintainer

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 1 comment.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/to/torcs/package.nix | Updated version to 1.3.8, removed obsolete patches, added hardening disable for format security, and added new maintainer |
| maintainers/maintainer-list.nix | Added pixel-87 maintainer entry |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
