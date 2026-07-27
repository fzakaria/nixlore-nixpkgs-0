From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: avoid massive chain of optionalAttrs
Date: Mon, 27 Jul 2026 19:26:57 +0000
Message-ID: <542082.r4790693993@nixpkgs.nixlore.dev>
In-Reply-To: <542082@nixpkgs.nixlore.dev>
References: <542082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542082#pullrequestreview-4790693993
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I used `NIX_SHOW_STATS=1` and `NIX_SHOW_STATS_PATH=haskell.json` on eight representative haskellPackages -- pandoc, lens, aeson, conduit, hlint, shellcheck, cabal-install, and haskell-language-server -- and saw a 25% drop in attrset merges, 8% drop in thunks, 15% drop in function calls, and everything else net neutral.

That's worth it enough for me.

I'll let the Haskell maintainers merge it though.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
