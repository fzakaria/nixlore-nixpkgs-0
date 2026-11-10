From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [haskell-updates] haskell.packages.ghc9125: 9.12.4.20260713 -> 9.12.4.20261102
Date: Tue, 10 Nov 2026 08:25:35 +0000
Message-ID: <585146.c6762634065@nixpkgs.nixlore.dev>
In-Reply-To: <585146@nixpkgs.nixlore.dev>
References: <585146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585146#issuecomment-6762634065
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://discourse.haskell.org/t/ghc-9-12-5-rc4-is-now-available/14991, this will be the last RC assuming no regressions. Our build has gone through and did not show any significant new failures, so I guess chances are very high that this will be finally released in the week of November 17th.

We have until the 14th, so just a couple more days, to merge haskell-updates into staging to get it into 26.11. I suggest we do that now and then backport the final update to 9.12.5 when it's available.

This will cause quite some breakage, but `mergeable` succeeds right now. Everything else can be fixed afterwards, if people suddenly care (which they mostly did not, so far).
