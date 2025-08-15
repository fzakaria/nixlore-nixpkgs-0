From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] carapace: 1.3.3 -> 1.4.1
Date: Fri, 15 Aug 2025 07:19:07 +0000
Message-ID: <433904.r3123139425@nixpkgs.nixlore.dev>
In-Reply-To: <433904@nixpkgs.nixlore.dev>
References: <433904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433904#pullrequestreview-3123139425
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull Request Overview

This PR backports updates to nushell (0.105.1 → 0.106.1) and carapace (1.3.3 → 1.4.1) to resolve compatibility issues in nixpkgs-25.05 branch. The changes address breaking changes between these tools that were causing integration failures.

Key changes:
- Updated nushell version with new hash values and additional Darwin-specific test skips
- Updated carapace version with new hash and vendor hash values

### Reviewed Changes

Copilot reviewed 2 out of 2 changed files in this pull request and generated 1 comment.

| File | Description |
| ---- | ----------- |
| pkgs/shells/nushell/default.nix | Version bump from 0.104.0 to 0.106.1 with updated hashes and additional Darwin test exclusions |
| pkgs/shells/carapace/default.nix | Version bump from 1.3.3 to 1.4.1 with updated source and vendor hashes |

---

**Tip:** Customize your code reviews with copilot-instructions.md. Create the file </NixOS/nixpkgs/new/master/.github?filename=copilot-instructions.md> or learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
You can also share your feedback on Copilot code review for a chance to win a $100 gift card. [Take the survey](https://survey.alchemer.com/s3/8395654/ccr-ips).
