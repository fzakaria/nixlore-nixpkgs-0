From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc963: drop
Date: Sat, 06 Sep 2025 18:29:52 +0000
Message-ID: <440410.c3262942788@nixpkgs.nixlore.dev>
In-Reply-To: <440410@nixpkgs.nixlore.dev>
References: <440410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440410#issuecomment-3262942788
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I replaced the "update ghc 9.6.3 bindist to 9.6.7" commit with "drop ghc 9.6.7 bindist" here. Still waiting on some builds to finish. I tested:
- GHC 9.8.4 on x86_64-linux (glibc) :heavy_check_mark: 
- GHC 9.8.4 on x86_64-linux (musl) :heavy_check_mark: 
- GHC 9.8.4 on aarch64-linux (glibc) :heavy_check_mark: 
- GHC 9.8.4 on aarch64-linux (musl) :heavy_check_mark: 
- GHC 9.8.4 on aarch64-darwin :heavy_check_mark: 
- GHC 9.10.2 on x86_64-linux (glibc) :heavy_check_mark: 
- GHC 9.10.2 on x86_64-linux (musl) :heavy_check_mark: 
- GHC 9.10.2 on aarch64-linux (glibc) :heavy_check_mark: 
- GHC 9.10.2 on aarch64-linux (musl) :heavy_check_mark: 
- GHC 9.10.2 on aarch64-darwin :heavy_check_mark: 

I did not test x86_64-darwin, yet.
