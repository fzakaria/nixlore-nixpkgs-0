From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc963: drop
Date: Sat, 06 Sep 2025 17:41:40 +0000
Message-ID: <440410.c3262761826@nixpkgs.nixlore.dev>
In-Reply-To: <440410@nixpkgs.nixlore.dev>
References: <440410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440410#issuecomment-3262761826
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there a reason not to bootstrap 9.8 from the 9.8.4 binary, as is used on AArch64 + Musl?

So far, I was able to build everything that I threw at `ghc984Binary`. I still have a few builds going on, but I think it might be best to just remove `ghc963Binary` entirely and rely on 9.8.4 bindist for bootstrapping both 9.8.4 source and 9.10.2 source.
