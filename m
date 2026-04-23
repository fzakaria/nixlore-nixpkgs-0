From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.4.106 -> 6.4.128
Date: Thu, 23 Apr 2026 01:15:31 +0000
Message-ID: <512461.r4158920710@nixpkgs.nixlore.dev>
In-Reply-To: <512461@nixpkgs.nixlore.dev>
References: <512461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512461#pullrequestreview-4158920710
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the Nixpkgs `metasploit` package to Metasploit Framework `6.4.128` and refreshes the vendored Bundler dependency set to match the new upstream release.

**Changes:**
- Bump `metasploit-framework` source to `6.4.128` (updated fetch hash).
- Regenerate `Gemfile.lock` and `gemset.nix` to reflect updated Ruby gem dependencies and checksums.
- Update the Gemfile git tag ref for `metasploit-framework`.

### Reviewed changes

Copilot reviewed 3 out of 4 changed files in this pull request and generated 1 comment.

| File | Description |
| ---- | ----------- |
| pkgs/tools/security/metasploit/default.nix | Bumps Metasploit version and updates the GitHub fetch hash. |
| pkgs/tools/security/metasploit/Gemfile | Updates the git tag ref to `6.4.128`. |
| pkgs/tools/security/metasploit/Gemfile.lock | Updates the locked dependency graph for the new upstream tag/revision. |
| pkgs/tools/security/metasploit/gemset.nix | Updates pinned gem versions and sha256s produced by bundix. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
