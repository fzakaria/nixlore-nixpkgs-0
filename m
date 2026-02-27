From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.17.0 -> 0.17.4
Date: Fri, 27 Feb 2026 05:15:43 +0000
Message-ID: <494592.r3864933723@nixpkgs.nixlore.dev>
In-Reply-To: <494592@nixpkgs.nixlore.dev>
References: <494592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494592#pullrequestreview-3864933723
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR updates the ollama package from version 0.15.6 to 0.17.4, a minor version bump that includes updated dependency hashes and a build configuration improvement.

**Changes:**
- Updated ollama version from 0.15.6 to 0.17.4
- Updated source and vendor hashes to match the new version
- Added `subPackages = [ "." ]` to explicitly build only the root package, following nixpkgs Go package conventions

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
