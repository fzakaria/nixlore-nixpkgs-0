From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] tutanota-desktop: 277.250414.1 -> 301.250806.1, adopt by s0ssh
Date: Sat, 09 Aug 2025 06:08:52 +0000
Message-ID: <432112.r3102792485@nixpkgs.nixlore.dev>
In-Reply-To: <432112@nixpkgs.nixlore.dev>
References: <432112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432112#pullrequestreview-3102792485
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

1. DO NOT target `nixos-*` branches: they are automatically populated by Hydra. Target `master` (for new content), `release-YY.MM` (for backports to stable) or `staging`/`staging-YY.MM` (the counterparts of the former two, specifically for mass-rebuild changes).
2. PR titles adhere to the same conventions as commit titles. Your should be named `tutanota-desktop: 277.250414.1 -> 301.250806.1, adopt by s0ssh`.
3. Speaking of adopting while updating: this PR should consist of 3 commits -- version bump > new maintainer entry > add to `meta.maintainers` (the exact order doesn't matter much, just make sure that the `maintainers: add s0ssh` should precede `tutanota-desktop: add s0ssh to maintainers`)
