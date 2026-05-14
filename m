From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghcHEAD: 9.15.20260322 -> 10.1.20260513
Date: Thu, 14 May 2026 21:49:01 +0000
Message-ID: <520202.c4455006952@nixpkgs.nixlore.dev>
In-Reply-To: <520202@nixpkgs.nixlore.dev>
References: <520202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520202#issuecomment-4455006952
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note this includes https://gitlab.haskell.org/ghc/ghc/-/commit/4a45a7dada9677bedf954563b0063764db9edff7 which would in theory allow us to change our `preInstall`. Still, I don't see how to really handle the weird requirements of re-configuring the bindist in a robust way, especially since it may change (accidentally) again in future versions.

Probably easiest to just continue re-passing `configureFlags`.
