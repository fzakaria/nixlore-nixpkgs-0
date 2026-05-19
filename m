From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins = {tmux-sm, t-smart-tmux-session-manager}: init at 0-unstable-2026-05-14
Date: Tue, 19 May 2026 11:43:52 +0000
Message-ID: <520073.r4318552010@nixpkgs.nixlore.dev>
In-Reply-To: <520073@nixpkgs.nixlore.dev>
References: <520073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520073#pullrequestreview-4318552010
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR adds a new `tmux-sm` entry to the `pkgs/misc/tmux-plugins` plugin set, packaging the upstream `vimlinuz/tmux-sm` tmux plugin and wrapping its helper scripts so required CLI tools are on `PATH`.

**Changes:**
- Added new `tmux-sm` tmux plugin derivation pinned to `0-unstable-2026-05-14` (Git revision + fixed-output hash).
- Wrapped `scripts/session-manager` and `scripts/sessionizer` with `makeWrapper` to provide required runtime dependencies via `PATH`.

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master?filename=.github/instructions/*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
