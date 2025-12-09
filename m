From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/chrony: add pool support
Date: Tue, 09 Dec 2025 06:15:16 +0000
Message-ID: <469195.r3555656902@nixpkgs.nixlore.dev>
In-Reply-To: <469195@nixpkgs.nixlore.dev>
References: <469195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469195#pullrequestreview-3555656902
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This pull request adds support for NTP pool configuration to the chrony NixOS module, complementing the existing NTP server configuration.

- Adds a new `pools` option to specify NTP pools to synchronize with
- Adds a new `poolOption` to configure options for pool directives (similar to `serverOption`)
- Updates the `initstepslew` configuration to include pools alongside servers

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
