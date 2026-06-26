From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] metasploit: 6.4.138 -> 6.4.141
Date: Fri, 26 Jun 2026 03:45:01 +0000
Message-ID: <535464.r4576539096@nixpkgs.nixlore.dev>
In-Reply-To: <535464@nixpkgs.nixlore.dev>
References: <535464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535464#pullrequestreview-4576539096
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the Nixpkgs `metasploit-framework` package to the upstream `6.4.141` tag and refreshes the Bundler dependency lock/gemset to match the new release.

**Changes:**
- Bump `metasploit-framework` from `6.4.138` to `6.4.141` and update the source hash.
- Update the pinned upstream Git tag/ref in `Gemfile` and `Gemfile.lock`.
- Regenerate `Gemfile.lock` and `gemset.nix` to reflect updated Ruby dependencies (notably Rails components moving to `8.0.5`).

### Reviewed changes

Copilot reviewed 3 out of 4 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/tools/security/metasploit/default.nix | Bumps package version and updates the fetched source hash to `6.4.141`. |
| pkgs/tools/security/metasploit/Gemfile | Updates the pinned `metasploit-framework` Git tag ref to `6.4.141`. |
| pkgs/tools/security/metasploit/Gemfile.lock | Refreshes locked gem graph for the new upstream version (including Rails 8.0.5 and other gem bumps). |
| pkgs/tools/security/metasploit/gemset.nix | Updates gem hashes/versions to align with the refreshed lockfile and upstream tag. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
