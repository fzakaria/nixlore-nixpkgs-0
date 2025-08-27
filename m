From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merge haskell-updates into staging-next or master
Date: Wed, 27 Aug 2025 19:16:04 +0000
Message-ID: <427145.c3229456439@nixpkgs.nixlore.dev>
In-Reply-To: <427145@nixpkgs.nixlore.dev>
References: <427145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427145#issuecomment-3229456439
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, understood. What would "big" and "small" in terms of these jobsets? Would that basically be:
- Stabilizing is `release-haskell.nix`, but just for x86_64-linux.
- Before merge is the same, but for all 4 platforms?

Or would we just do the main jobset in `release.nix` before merge? (then the 1k number doesn't matter anymore)

If you mean something inbetween, aka building more packages than in release-haskell, but fewer than the full set: How do we decide which?
