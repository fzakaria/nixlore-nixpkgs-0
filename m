From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets: make it easier to override builtin plugins
Date: Wed, 14 Jan 2026 22:23:36 +0000
Message-ID: <471166.c3751974217@nixpkgs.nixlore.dev>
In-Reply-To: <471166@nixpkgs.nixlore.dev>
References: <471166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471166#issuecomment-3751974217
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we get this merged to fix that issue and then move on to #477084? I've been a little frustrated with you asking for changes and then insisting on merging your own PRs first (and having me rebase), even if they're more complex, and then finally closing my PR without merging it. I feel like I've wasted a lot of effort here and my initial issue (`pluginOverrides` cannot be used to override builtin plugins) is still not solved.

I wouldn't have minded at all approving and merging this PR before https://github.com/NixOS/nixpkgs/pull/271387 got merged and I updated [my PR](https://github.com/NixOS/nixpkgs/pull/477084). It's just that `beets.passthru.tests.beets-with-new-builtin-plugin` fails here... I [commented about it earlier](https://github.com/NixOS/nixpkgs/pull/471166#pullrequestreview-3612113835). Also, I truly don't see how these 2 PRs will go along together, and `finalAttrs` pattern is so much better.
