From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc963: drop
Date: Thu, 18 Sep 2025 15:09:42 +0000
Message-ID: <440410.c3308026270@nixpkgs.nixlore.dev>
In-Reply-To: <440410@nixpkgs.nixlore.dev>
References: <440410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440410#issuecomment-3308026270
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I can try again with GHC 9.10.3 - maybe that already changed something. But I'd do that in a separate PR, not here.

Sure. We should probably try and look into this soon since we'd ideally want to avoid `haskellPackages` requiring a chain of two source built GHCs to start building…
