From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cosmic-greeter: add cosmic icons
Date: Sat, 23 May 2026 05:34:33 +0000
Message-ID: <523250.r4349852394@nixpkgs.nixlore.dev>
In-Reply-To: <523250@nixpkgs.nixlore.dev>
References: <523250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523250#pullrequestreview-4349852394
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

> [!NOTE]
> Copilot was unable to run its full agentic suite in this review.

Adds COSMIC icon theme to the `cosmic-greeter` NixOS module so icons are available after a recent upstream update.

**Changes:**
- Include `pkgs.cosmic-icons` in `environment.systemPackages` when `services.displayManagers.cosmic-greeter.enable = true`.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
