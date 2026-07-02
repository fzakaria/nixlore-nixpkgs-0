From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.38 -> Nightly 2026-09-13; ghc: 9.10.3 -> 9.12.5-rc3
Date: Thu, 02 Jul 2026 10:44:57 +0000
Message-ID: <521260.c4864848929@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260#issuecomment-4864848929
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The current state of this PR:
- With the exception of [`haskellPackages.implicit`](https://github.com/NixOS/nixpkgs/pull/521260#issuecomment-4863647696) all currently still open failing builds from https://github.com/NixOS/nixpkgs/pull/521260#issuecomment-4835895120 had been mentioned in the earlier comment some weeks ago - this means all maintainers had plenty of time to look at their packages, we are well beyond the minimum of 7 days required for a merge.
- The `mergeable` job now passes as well.

According to https://discourse.haskell.org/t/ghc-9-12-5-rc2-is-now-available/14313/3 there will be another RC for GHC 9.12.5. Once that RC hits and doesn't show any regressions, I believe we could send this PR on its way to staging already - we might not need to wait until the final 9.12.5 is released, depending on where in the staging cycle we will be, we might as well merge the final bump to 9.12.5 into staging-next.

Since the hard blockers for a merge have been resolved, **I urge all maintainers** who have been pinged, but not acted, yet, **to look at their failing packages**, if they don't want to have them broken eventually.

Once this is merged, I also plan to look at the maintainers who were pinged here and in earlier PRs and remove maintainer entries in cases where there has been no reaction repeatedly. "maintained" should not mean "I need it, so the haskell team will look at it".
