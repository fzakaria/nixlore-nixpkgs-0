From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.ghc902Binary: bump LLVM by wrapping `opt(1)`
Date: Fri, 05 Sep 2025 16:46:54 +0000
Message-ID: <440271.c3259050645@nixpkgs.nixlore.dev>
In-Reply-To: <440271@nixpkgs.nixlore.dev>
References: <440271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440271#issuecomment-3259050645
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then perhaps we shouldn’t specifically default to 9.4 solely for `pkgsStatic`…

Well, `pkgsStatic` for GHC 9.6 is even more broken in general, because Template Haskell will not work at all. So there is a good reason to stick to GHC 9.4 for that, right now.
