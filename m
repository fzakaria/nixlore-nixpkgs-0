From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc963: drop
Date: Sun, 14 Sep 2025 18:28:41 +0000
Message-ID: <440410.c3289759090@nixpkgs.nixlore.dev>
In-Reply-To: <440410@nixpkgs.nixlore.dev>
References: <440410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440410#issuecomment-3289759090
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It does not seem particularly urgent to me, removing 9.6.3 doesn't gain us that much.

I've found it useful recently that we have some LLVM specific stuff for 9.6.3 that exercises code paths that are used elsewhere though I can probably replace that with a test.

https://github.com/NixOS/nixpkgs/blob/88cef159e47c0dc56f151593e044453a39a6e547/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix#L193-L204

Should probably be removed in this PR as well if we're going to do this.
