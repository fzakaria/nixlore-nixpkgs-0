From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] hmcl: add libxkbcommon and jdk 25, don't use system glfw by default
Date: Sun, 26 Apr 2026 05:19:46 +0000
Message-ID: <513593.r4176556597@nixpkgs.nixlore.dev>
In-Reply-To: <513593@nixpkgs.nixlore.dev>
References: <513593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513593#pullrequestreview-4176556597
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Backports changes to the `hmcl` Nix package for `release-25.11` to improve compatibility with newer Minecraft/LWJGL behavior (GLFW handling) and Wayland requirements.

**Changes:**
- Switch the default bundled/selected Minecraft JDK from 17 to 25 for HMCL’s runtime discovery.
- Add `libxkbcommon` to Linux runtime dependencies (needed for Wayland scenarios).
- Stop forcing LWJGL to use the system GLFW via `JAVA_TOOL_OPTIONS`, and update `meta.longDescription` guidance.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
