From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc963: drop
Date: Tue, 16 Sep 2025 18:10:07 +0000
Message-ID: <440410.c3299830023@nixpkgs.nixlore.dev>
In-Reply-To: <440410@nixpkgs.nixlore.dev>
References: <440410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440410#issuecomment-3299830023
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would like to restrict the removals to what's necessary to make progress on other fronts for now. We are making a ton of big changes at relatively fast pace. A lot of these changes are stuck in staging or, even worse, haskell-updates, so we don't really have any indication on how it impacts downstream.

So the big thing here is visibility - and I think that plays into #427145. With the current setup of merging into staging, this significantly slows us down. If we were merging haskell-updates into master, we could potentially move much quicker, right?

Edit: Which could potentially be done as early as *this iteration*. Which would potentially allow us to do this drop in the next iteration, and then hopefully having still enough time for @emilazy's follow up work?
