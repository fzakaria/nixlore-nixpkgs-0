From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: add release note that attr name now needs to be used
Date: Tue, 16 Jun 2026 09:58:48 +0000
Message-ID: <532265.r4505232459@nixpkgs.nixlore.dev>
In-Reply-To: <532265@nixpkgs.nixlore.dev>
References: <532265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532265#pullrequestreview-4505232459
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

> [!NOTE]
> Copilot was unable to run its full agentic suite in this review.

Adds a release note entry documenting a behavior change in the NixOS test driver regarding how machine names are exposed to `testScript`.

**Changes:**
- Document that the test driver now exposes machines by their attribute name (attr name) rather than `system.name`
- Describe the previous behavior and the distinction between attr name and `system.name`

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
