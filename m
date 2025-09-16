From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc963: drop
Date: Tue, 16 Sep 2025 19:23:16 +0000
Message-ID: <440410.c3300051353@nixpkgs.nixlore.dev>
In-Reply-To: <440410@nixpkgs.nixlore.dev>
References: <440410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440410#issuecomment-3300051353
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAICT, this drop only affects the Darwin bootstrap path, and it’s easy to verify that the final bootstrap results should be identical, as I did in #440271, so I don’t see a reason it should be risky in any way unless there is a mismatch. (I have not done this verification, but I assume @wolfgangwalther could.)

I rebased and will rebuild GHC 9.10.3 now, to then look into that kind of verification.
