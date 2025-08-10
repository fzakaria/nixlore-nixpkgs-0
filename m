From: "s0ssh" <s0ssh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tutanota-desktop: 277.250414.1 -> 301.250806.1, adopt by s0ssh
Date: Sun, 10 Aug 2025 18:40:20 +0000
Message-ID: <432112.c3172820805@nixpkgs.nixlore.dev>
In-Reply-To: <432112@nixpkgs.nixlore.dev>
References: <432112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432112#issuecomment-3172820805
X-GitHub-Login: s0ssh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. DO NOT target `nixos-*` branches: they are automatically populated by Hydra. Target `master` (for new content), `release-YY.MM` (for backports to stable) or `staging`/`staging-YY.MM` (the counterparts of the former two, specifically for mass-rebuild changes).
> 
>     2. PR titles adhere to the same conventions as commit titles. Your should be named `tutanota-desktop: 277.250414.1 -> 301.250806.1, adopt by s0ssh`.
> 
>     3. Speaking of adopting while updating: this PR should consist of 3 commits -- version bump > new maintainer entry > add to `meta.maintainers` (the exact order doesn't matter much, just make sure that the `maintainers: add s0ssh` should precede `tutanota-desktop: add s0ssh to maintainers`)

Understood, thank you for bearing with me, since it's my first time contributing to nixpkgs. I've gone ahead and rebased the parent branch to `release-25.05`, changed the PR title, and split my changes into the commits as you described.

Let me know if there's anything else I should do for this PR (or look out for in the future). Thanks! =)
