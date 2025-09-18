From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc963: drop
Date: Thu, 18 Sep 2025 18:12:55 +0000
Message-ID: <440410.c3308921928@nixpkgs.nixlore.dev>
In-Reply-To: <440410@nixpkgs.nixlore.dev>
References: <440410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440410#issuecomment-3308921928
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should probably try and look into this soon since we'd ideally want to avoid `haskellPackages` requiring a chain of two source built GHCs to start building…

Right. Instead of discussing over a darwin bootstrap path through 9.6.3 or 9.6.7 for ages, let's focus on that - that path is indeed too long, especially for the soon-to-be-default-version. Will start building a few things.
