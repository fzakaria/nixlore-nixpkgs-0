From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darktable: Re-enable AVIF support
Date: Fri, 27 Mar 2026 14:05:56 +0000
Message-ID: <504112.r4021419821@nixpkgs.nixlore.dev>
In-Reply-To: <504112@nixpkgs.nixlore.dev>
References: <504112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504112#pullrequestreview-4021419821
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR re-enables AVIF support for the `darktable` package in nixpkgs by restoring `libavif` as a build input, now that the previously referenced build-system issues are no longer a blocker.

**Changes:**
- Re-add `libavif` to `darktable`’s `buildInputs`, enabling AVIF-related functionality during build/runtime feature detection.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
