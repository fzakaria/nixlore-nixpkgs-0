From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] semgrep: 1.161.0 -> 1.164.0
Date: Tue, 02 Jun 2026 21:26:05 +0000
Message-ID: <527300.r4413744929@nixpkgs.nixlore.dev>
In-Reply-To: <527300@nixpkgs.nixlore.dev>
References: <527300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527300#pullrequestreview-4413744929
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

> [!NOTE]
> Copilot was unable to run its full agentic suite in this review.

Updates the Semgrep Python package set to a newer release and refreshes related build/test inputs and vendored component pins.

**Changes:**
- Bump `semgrep` version to `1.164.0` and update hashes/pins (including semgrep-interfaces and platform wheel metadata).
- Reorganize Semgrep runtime vs check dependencies and expand `nativeCheckInputs` for the test suite.
- Minor formatting/argument ordering adjustments in Semgrep core Nix expression.

### Reviewed changes

Copilot reviewed 3 out of 3 changed files in this pull request and generated no comments.

| File | Description |
| ---- | ----------- |
| pkgs/development/python-modules/semgrep/semgrep-core.nix | Minor argument list formatting/order adjustment. |
| pkgs/development/python-modules/semgrep/default.nix | Reclassifies runtime vs check deps; updates/extends pytest-related check inputs; tweaks disabled tests ordering/comments. |
| pkgs/development/python-modules/semgrep/common.nix | Version bump to 1.164.0 with updated source hashes, interface pin, and core wheel platform/hash metadata. |

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
