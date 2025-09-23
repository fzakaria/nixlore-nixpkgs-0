From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.packages.ghc{94,96,98,912}.haskell-language-server: Fix build
Date: Tue, 23 Sep 2025 09:31:08 +0000
Message-ID: <444937.c3323142542@nixpkgs.nixlore.dev>
In-Reply-To: <444937@nixpkgs.nixlore.dev>
References: <444937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444937#issuecomment-3323142542
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure how you tested, but CI tells me that 3 packages are currently "removed":

```
Removed packages (3)
    haskell.packages.ghc94.haskell-language-server
    haskell.packages.ghc96.haskell-language-server
    haskell.packages.ghc98.haskell-language-server
```

That's because the haskell package `retrie-1.2.3` is currently marked as broken. Apparently this PR changes dependencies in a way that these 3 depend on that?
