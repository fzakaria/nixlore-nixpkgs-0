From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc984Binary: fix build on systems with older glibc
Date: Thu, 12 Feb 2026 09:43:34 +0000
Message-ID: <488746.r3789850792@nixpkgs.nixlore.dev>
In-Reply-To: <488746@nixpkgs.nixlore.dev>
References: <488746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488746#pullrequestreview-3789850792
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I confirmed the `patchShebangs` call did not break the build for me.

I did not verify the comment about LD_LIBRARY_PATH etc in its entirety, I don't feel like setting up this scenario with an older glibc by hand.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
