From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc902Binary: bump LLVM by wrapping `opt(1)`
Date: Sat, 06 Sep 2025 14:15:12 +0000
Message-ID: <440271.c3262256087@nixpkgs.nixlore.dev>
In-Reply-To: <440271@nixpkgs.nixlore.dev>
References: <440271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440271#issuecomment-3262256087
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should merge this onto the fastest branch possible and then cherry pick the changes onto haskell-updates (or the other way around) so we get better visibility (though it is somewhat pointless since the problems are unlikely to become apparent on x86_64-linux) and avoid painful merge conflicts later.

I would prefer not to break master if we can avoid it. We can of course split out the bindist changes and target staging (if you're using that for the LLVM changes as well). If we take too long reviewing the other batch of changes, so be it.
