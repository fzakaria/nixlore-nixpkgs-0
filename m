From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duckdb: 1.3.2 -> 1.4.1; python3Packages.duckdb: 1.3.2 -> 1.4.1; python3Packages.{sqlglot,narwhals,frictionless}: fixes
Date: Wed, 24 Sep 2025 04:12:35 +0000
Message-ID: <444225.c3326391601@nixpkgs.nixlore.dev>
In-Reply-To: <444225@nixpkgs.nixlore.dev>
References: <444225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444225#issuecomment-3326391601
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@onnimonni if you review and merge (fast-forward only via git cli to avoid clobbering the commits and their hashes) https://github.com/onnimonni/nixpkgs/pull/1 (that PR is directly targeted into the source branch of this PR on your fork and a restricted nixpkgs-review build succeeded on all supported platforms for `duckdb` and `python3Packages.duckdb` from its HEAD in https://github.com/NixOS/nixpkgs/pull/444982#issuecomment-3326436769) it will then bring this PR up-to-date with 
- @sikmir's suggestions from https://github.com/NixOS/nixpkgs/pull/444225#issuecomment-3323599695 
- my updated draft of the python3Packages.duckdb derivation from #445695. 

Then, I think we would have what we need here to continue the discussion.

If you don't want to do that for any reason, we could consider migrating the discussion to #445695, which contains the same set of changes that would arrive here after merging https://github.com/onnimonni/nixpkgs/pull/1, but it's up to you.

https://github.com/NixOS/nixpkgs/pull/445695#issuecomment-3326683779 contains instructions for downloading the `duckdb` and `python3Packages.duckdb` build outputs from my cachix cache across the four common platform-system pairs if anyone would like to experiment locally with the build outputs.
