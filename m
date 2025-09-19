From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc963: drop
Date: Fri, 19 Sep 2025 10:20:12 +0000
Message-ID: <440410.c3311605387@nixpkgs.nixlore.dev>
In-Reply-To: <440410@nixpkgs.nixlore.dev>
References: <440410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440410#issuecomment-3311605387
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should probably try and look into this soon since we'd ideally want to avoid `haskellPackages` requiring a chain of two source built GHCs to start building…

Did that in #444249. We should probably do that before or together with the haskell-updates merge to avoid that lengthy bootstrap path.
