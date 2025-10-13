From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc963Binary: drop
Date: Mon, 13 Oct 2025 17:04:50 +0000
Message-ID: <444249.c3398343640@nixpkgs.nixlore.dev>
In-Reply-To: <444249@nixpkgs.nixlore.dev>
References: <444249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444249#issuecomment-3398343640
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dropped the commit to remove i686 bootstrap.

> I think we can retain i686 without adding conditionals even, I'm currently looking into it.

That would be great. Since I already *have* the conditionals and the PR fixes aarch64-linux musl + shortens the bootstrap path for the default GHC on darwin, I'd like to merge with the conditionals in place for now. If it works out what you try, we can put this on top!

@emilazy addressed your review, can you have another look?
