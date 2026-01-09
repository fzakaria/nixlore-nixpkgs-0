From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushellPlugins.desktop_notifications: Add Darwin platforms
Date: Fri, 09 Jan 2026 05:56:46 +0000
Message-ID: <478305.r3642514206@nixpkgs.nixlore.dev>
In-Reply-To: <478305@nixpkgs.nixlore.dev>
References: <478305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478305#pullrequestreview-3642514206
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR adds Darwin (macOS) platform support to the `nushellPlugins.desktop_notifications` package by expanding the `meta.platforms` attribute to include both Linux and Darwin platforms.

- Updated `meta.platforms` from `lib.platforms.linux` to `lib.platforms.linux ++ lib.platforms.darwin`

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
