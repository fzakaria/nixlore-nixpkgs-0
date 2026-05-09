From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bottles-unwrapped: fix vulkan detection by adding vulkan-tools
Date: Sat, 09 May 2026 18:54:08 +0000
Message-ID: <518473.r4258361575@nixpkgs.nixlore.dev>
In-Reply-To: <518473@nixpkgs.nixlore.dev>
References: <518473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518473#pullrequestreview-4258361575
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR updates the `bottles-unwrapped` package definition to ensure Bottles’ Vulkan support detection works at runtime by providing `vulkaninfo` via `vulkan-tools`.

**Changes:**
- Add `vulkan-tools` to the derivation arguments.
- Include `vulkan-tools` in `propagatedBuildInputs` so `vulkaninfo` is available at runtime.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
