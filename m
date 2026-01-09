From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hmcl: add xrandr to PATH for LWJGL 2 support
Date: Fri, 09 Jan 2026 03:31:28 +0000
Message-ID: <478280.r3642207597@nixpkgs.nixlore.dev>
In-Reply-To: <478280@nixpkgs.nixlore.dev>
References: <478280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478280#pullrequestreview-3642207597
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR adds the `xrandr` executable to the PATH for HMCL to support LWJGL 2, fixing issue #478262. The change ensures that the xrandr binary is available at runtime for games using the older LWJGL 2 library.

**Key Changes:**
- Added `xorg.xrandr` to the PATH using `lib.makeBinPath`, conditionally included only on Linux platforms

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
