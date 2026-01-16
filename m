From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ninja: change substituteInPlace to use --replace-fail option
Date: Fri, 16 Jan 2026 17:53:10 +0000
Message-ID: <480765.r3672045167@nixpkgs.nixlore.dev>
In-Reply-To: <480765@nixpkgs.nixlore.dev>
References: <480765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480765#pullrequestreview-3672045167
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR improves the robustness of the `ninja` package build process by adding the `--replace-fail` flag to the `substituteInPlace` command in the `postPatch` phase. This ensures that the build will fail explicitly if the string substitution does not occur as expected, rather than silently continuing with potentially incorrect configuration.

**Changes:**
- Updated `substituteInPlace` command to use `--replace-fail` flag for more reliable error detection

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
