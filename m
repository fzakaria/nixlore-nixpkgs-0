From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.packages.ghc902Binary: fix the eval
Date: Thu, 11 Dec 2025 10:05:44 +0000
Message-ID: <460053.c3641179400@nixpkgs.nixlore.dev>
In-Reply-To: <460053@nixpkgs.nixlore.dev>
References: <460053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460053#issuecomment-3641179400
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So essentially we only care about a tiny subset of this package set, which we require to build later GHC versions. Should we maybe restructure things, so that the `ghcxxBinary` package sets are not even exposed? I don't think we have any intent to actually make them work...

Trying that in #469851.
