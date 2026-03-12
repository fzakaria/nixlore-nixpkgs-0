From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glfw3-minecraft: expand Wayland window position patch
Date: Thu, 12 Mar 2026 09:13:06 +0000
Message-ID: <499191.r3935010234@nixpkgs.nixlore.dev>
In-Reply-To: <499191@nixpkgs.nixlore.dev>
References: <499191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499191#pullrequestreview-3935010234
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR expands the existing `window-position.patch` for the `glfw3` Nix package to also suppress the `GLFW_FEATURE_UNAVAILABLE` error in `_glfwSetWindowPosWayland`, preventing Minecraft Forge from crashing on native Wayland due to strict error callbacks. The patch format is also cleaned up from a git-format patch to a plain unified diff.

**Changes:**
- Extended the `fprintf(stderr, ...)` demotion from `_glfwGetWindowPosWayland` to also cover `_glfwSetWindowPosWayland`
- Simplified the patch format from a git-commit-style patch to a plain unified diff with a descriptive header

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
