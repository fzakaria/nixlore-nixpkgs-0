From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oh-my-zsh: Fix pathsToLink type error
Date: Sun, 23 Nov 2025 19:07:37 +0000
Message-ID: <464334.r3497944897@nixpkgs.nixlore.dev>
In-Reply-To: <464334@nixpkgs.nixlore.dev>
References: <464334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464334#pullrequestreview-3497944897
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Pull request overview

This PR fixes a type error in the oh-my-zsh NixOS module where `pathsToLink` was incorrectly specified as a string instead of a list.

- Corrects the `pathsToLink` parameter in `buildEnv` call to be a list

---

💡 Add Copilot custom instructions </NixOS/nixpkgs/new/master/.github/instructions?filename=*.instructions.md> for smarter, more guided reviews. Learn how to get started <https://docs.github.com/en/copilot/customizing-copilot/adding-repository-custom-instructions-for-github-copilot>.
