From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc902Binary: bump LLVM by wrapping `opt(1)`
Date: Fri, 05 Sep 2025 07:47:23 +0000
Message-ID: <440271.c3257403515@nixpkgs.nixlore.dev>
In-Reply-To: <440271@nixpkgs.nixlore.dev>
References: <440271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440271#issuecomment-3257403515
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should target `haskell-updates` with this, even though that means it might take a tad longer. That's because otherwise we will have to resolve the conflicts with #439323, #422342 and #381265 much later, when merging between haskell-updates and staging etc. That's assuming that the current staging cycle will still take a while due to x86_64-darwin rebuilds - and then we're off to another round of staging-25.05 - so before this would get to us via staging, it would still take a few weeks.
