From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadcode: init at 0.42.0
Date: Tue, 10 Mar 2026 09:01:15 +0000
Message-ID: <495493.r3920826036@nixpkgs.nixlore.dev>
In-Reply-To: <495493@nixpkgs.nixlore.dev>
References: <495493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495493#pullrequestreview-3920826036
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR adds a new Nixpkgs package for the Go `deadcode` tool (from `golang.org/x/tools`) at version `0.42.0`, enabling users to install and run `deadcode` directly from nixpkgs.

**Changes:**
- Introduce `pkgs/by-name/de/deadcode/package.nix` using `buildGoModule`.
- Fetch `golang/tools` at tag `v0.42.0` and build the `cmd/deadcode` subpackage.
- Define standard `meta` (description, homepage, license, maintainer, mainProgram).

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
