From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haskell.compiler.ghc{9102,9122}: drop
Date: Fri, 12 Sep 2025 13:07:46 +0000
Message-ID: <439323.c3285229642@nixpkgs.nixlore.dev>
In-Reply-To: <439323@nixpkgs.nixlore.dev>
References: <439323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439323#issuecomment-3285229642
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebased over the addition of GHC 9.10.3. Also added a commit to drop GHC 9.10.2 - although that's technically not covered by the GHC Deprecation Policy, yet, because there is no Stackage release for it.

I assume the addition of GHC 9.10.3 doesn't change anything wrt the drop of GHC 9.10.1, so still keeping as draft for later.
