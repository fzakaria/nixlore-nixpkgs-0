From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {gsoap,voms}: enable on darwin
Date: Mon, 15 Dec 2025 18:28:17 +0000
Message-ID: <471093.r3579587184@nixpkgs.nixlore.dev>
In-Reply-To: <471093@nixpkgs.nixlore.dev>
References: <471093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471093#pullrequestreview-3579587184
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR enables the `gsoap` and `voms` packages on Darwin (macOS) platforms by updating their platform compatibility from Linux-only to Unix-based systems.

- Changed platform support from `platforms.linux` to `platforms.unix` for both packages
- Added `veprbl` as a co-maintainer for both packages
- Removed outdated comment in voms about gsoap being Linux-only

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/gs/gsoap/package.nix | Updated platform support to unix and added veprbl as maintainer |
| pkgs/by-name/vo/voms/package.nix | Updated platform support to unix, added veprbl as maintainer, and removed outdated comment about gsoap Linux-only limitation |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
