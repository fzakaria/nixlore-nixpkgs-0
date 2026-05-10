From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: 2.53.0 -> 2.54.0
Date: Sun, 10 May 2026 04:41:50 +0000
Message-ID: <518571.r4258860346@nixpkgs.nixlore.dev>
In-Reply-To: <518571@nixpkgs.nixlore.dev>
References: <518571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518571#pullrequestreview-4258860346
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the `git` package derivation in nixpkgs to Git 2.54.0 and drops a previously carried Darwin `osxkeychain` patch that is now upstream.

**Changes:**
- Bump Git from 2.53.0 to 2.54.0 (including source hash update).
- Remove the `osxkeychain`-related patching (including deleting the now-unneeded local Rust-link patch file).

### Reviewed changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/by-name/gi/git/package.nix | Updates Git version/hash and removes `osxkeychain` patch usage. |
| pkgs/by-name/gi/git/osxkeychain-link-rust_lib.patch | Removes an obsolete downstream patch file (no longer referenced). |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
