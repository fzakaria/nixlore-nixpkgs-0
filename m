From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.38 -> Nightly 2026-09-13; ghc: 9.10.3 -> 9.12.5-rc3
Date: Tue, 20 Oct 2026 08:30:32 +0000
Message-ID: <521260.c6286832110@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260#issuecomment-6286832110
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we want to merge #511229 this cycle?

I'd say the more important question at this point in time is: Will we be able to merge this cycle at all?

Depending on whether one sees this update of GHC as a breaking change, we will technically have to finish this PR within 6 days, before breaking changes are not allowed anymore for 26.11. At the current rate of resolving blockers, I doubt this will happen. Personally, I won't have more time than in recent months anytime soon - and I'm not sure whether sterni will have either.

So unless others step up and fix the remaining blockers, we might end up with a full release cycle without any hackage bump. Whoops.
