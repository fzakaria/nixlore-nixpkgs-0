From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rke2: update all packages
Date: Fri, 06 Feb 2026 20:07:50 +0000
Message-ID: <487614.c3862346522@nixpkgs.nixlore.dev>
In-Reply-To: <487614@nixpkgs.nixlore.dev>
References: <487614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487614#issuecomment-3862346522
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> PS: Should we be making one big PR like this if multiple versions update at once, or would it be better to make a separate one for each?

That's a good question. Lately I go for one PR but that's mostly out of lazyness. There are arguments for both:

Separate PRs:

- Backports are easier to handle via labels, as you mentioned
- Compatible with automatic updates of @r-ryantm, it shouldn't create updates if a PR is already open. If the bot is faster we don't have to update all packages manually

Single PR:

- Opening and reviewing one PR is less time intensive
- No danger to forget a PR (I think that happened in the past)

It seems that nextcloud prefers single PRs: https://github.com/NixOS/nixpkgs/pull/480359. Both options would be fine for me (slightly preferring single PRs). Do you have a preference?

PS: Maybe we can avoid issues with automatic updates if we mention the names of all packages in the PR title like nextcloud does
