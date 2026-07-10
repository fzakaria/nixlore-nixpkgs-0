From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hyprland: allow root wrapper to be disabled
Date: Fri, 10 Jul 2026 19:50:28 +0000
Message-ID: <540487.r4674523797@nixpkgs.nixlore.dev>
In-Reply-To: <540487@nixpkgs.nixlore.dev>
References: <540487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540487#pullrequestreview-4674523797
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

Adds a configurable opt-out for the Hyprland `security.wrappers` root/capability wrapper in the NixOS Hyprland module, intended to let users avoid wrapper-induced environment sanitization issues (e.g. `TZDIR` being dropped).

**Changes:**
- Introduces `programs.hyprland.rootWrapper.enable` (default `true`) to control whether the root/capability wrapper is used.
- Wires the new option into `security.wrappers.Hyprland.enable` so the wrapper can be disabled via module configuration.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
