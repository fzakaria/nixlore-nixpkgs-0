From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yaak: add gsettings-desktop-schemas and dconf
Date: Mon, 01 Jun 2026 08:26:35 +0000
Message-ID: <526660.r4399627191@nixpkgs.nixlore.dev>
In-Reply-To: <526660@nixpkgs.nixlore.dev>
References: <526660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526660#pullrequestreview-4399627191
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

> [!NOTE]
> Copilot was unable to run its full agentic suite in this review.

Updates the Nix packaging for `yaak` to improve Linux runtime behavior by adding GNOME settings/runtime deps and wrapping the app with WebKitGTK environment defaults.

**Changes:**
- Add `gsettings-desktop-schemas` and `dconf` as package inputs.
- Add a Linux-only `postFixup` wrapper that sets WebKitGTK env defaults (DMA-BUF renderer and compositing mode).

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
