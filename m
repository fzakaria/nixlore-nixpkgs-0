From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beets: make it easier to override builtin plugins
Date: Wed, 14 Jan 2026 19:12:35 +0000
Message-ID: <471166.c3751173210@nixpkgs.nixlore.dev>
In-Reply-To: <471166@nixpkgs.nixlore.dev>
References: <471166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471166#issuecomment-3751173210
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR is very small (17 lines) and still applicable; I've looked at this derivation a ton lately and I'm still not sure how to override builtin plugins without it.

I'm not sure I understand the hesitancy to merge it / the rush to close it. The design in #477084 is likely better in the longer term (although there's a ton of `passthru` attributes that are not super obvious to users looking to edit the set of enabled plugins, e.g. `base` vs `overrides` vs `enabled`), but definitely more complex.

Can we get this merged to fix that issue and then move on to #477084? I've been a little frustrated with you asking for changes and then insisting on merging your own PRs first (and having me rebase), even if they're more complex, and then finally closing my PR without merging it. I feel like I've wasted a lot of effort here and my initial issue (`pluginOverrides` cannot be used to override builtin plugins) is still not solved.
