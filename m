From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.4.141 -> 6.4.144
Date: Sun, 19 Jul 2026 05:05:50 +0000
Message-ID: <543417.r4730133130@nixpkgs.nixlore.dev>
In-Reply-To: <543417@nixpkgs.nixlore.dev>
References: <543417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543417#pullrequestreview-4730133130
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the Nixpkgs `metasploit-framework` package to the 6.4.144 upstream release, aligning the pinned upstream Git tag/commit and refreshing the Ruby dependency lockfiles used by the `bundlerEnv` build.

**Changes:**
- Bump `metasploit-framework` from `6.4.141` to `6.4.144` and update the `fetchFromGitHub` source hash.
- Refresh `Gemfile`, `Gemfile.lock`, and `gemset.nix` to match the new upstream tag and updated gem dependency set (including adding `rbs` and dropping `psych` from the lock/gemset).

### Reviewed changes

Copilot reviewed 3 out of 4 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/tools/security/metasploit/default.nix | Version bump and updated upstream `fetchFromGitHub` hash for 6.4.144. |
| pkgs/tools/security/metasploit/Gemfile | Update the pinned `metasploit-framework` Git tag reference to 6.4.144. |
| pkgs/tools/security/metasploit/Gemfile.lock | Lockfile refresh to 6.4.144 and updated resolved gem versions/deps. |
| pkgs/tools/security/metasploit/gemset.nix | Regenerated gemset entries (versions/hashes) to match the updated lockfile and upstream tag. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
