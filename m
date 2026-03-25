From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ida-free: 9.2 -> 9.3
Date: Wed, 25 Mar 2026 08:31:16 +0000
Message-ID: <503287.r4004883257@nixpkgs.nixlore.dev>
In-Reply-To: <503287@nixpkgs.nixlore.dev>
References: <503287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503287#pullrequestreview-4004883257
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Updates the `ida-free` Nix package to the latest upstream release, aligning the pinned installer and patchelf behavior with IDA Free 9.3.

**Changes:**
- Bump `ida-free` from `9.2` to `9.3`
- Update the required installer hash for the new release
- Extend `autoPatchelfIgnoreMissingDeps` to include `libQt6WaylandCompositor.so.6` (Qt6 Wayland component)

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
