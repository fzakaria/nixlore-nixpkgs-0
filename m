From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.25 -> LTS 24.26
Date: Tue, 06 Jan 2026 10:51:34 +0000
Message-ID: <475278.c3714240747@nixpkgs.nixlore.dev>
In-Reply-To: <475278@nixpkgs.nixlore.dev>
References: <475278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475278#issuecomment-3714240747
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One annoyance is that ghc-lib and friends haven't updated to the 9.12.3 versions in Stackage LTS yet and they do not seem to build with GHC 9.12.3 as a result. Would be nice to have them with Stackage LTS 24.27, but I don't know what the timeline for that is.

It seems like GHC 9.12.3 is broken similarly to how 9.12.1 was, see https://discourse.haskell.org/t/ghc-9-12-3-is-now-available/13454. So maybe 9.12.3 support is not really that important rn.
