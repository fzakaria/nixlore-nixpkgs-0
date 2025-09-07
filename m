From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc924Binary: drop
Date: Sun, 07 Sep 2025 19:07:25 +0000
Message-ID: <440976.c3263979292@nixpkgs.nixlore.dev>
In-Reply-To: <440976@nixpkgs.nixlore.dev>
References: <440976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440976#issuecomment-3263979292
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I spent a good few years as a Haskeller, so I have lingering sympathies even if your Nixpkgs infrastructure scares me :)

I’m undrafting this, since the obvious issues have been resolved and it still seems like the right direction to me: if 9.4.8 is going to be a load‐bearing part of bootstrap paths, then it should be used as such consistently, and if we’re stuck with 9.4.8 for now anyway, then it’s better to rely on it than adding 9.2 into the equation just for (non‐exotic) bootstrap purposes.

I have not actually confirmed that the bootstrap works, and even if it does, @sternenseemann will presumably have more enlightened opinions than I about whether using the source build here makes sense, or whether we should introduce a `ghc948Binary` using the official tarballs.
