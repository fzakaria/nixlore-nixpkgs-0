From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.38 -> Nightly 2026-09-13; ghc: 9.10.3 -> 9.12.5-rc3
Date: Mon, 26 Oct 2026 11:59:42 +0000
Message-ID: <521260.c6415462414@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260#issuecomment-6415462414
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> end up with a full release cycle without any hackage bump

If it takes breaking a few packages now and then to get more attention on Haskell packages, that's a price worth paying, fwiw. Beats having an outdated package set with unnecessary bugs and quite possibly some vulnerabilities.

> Depending on whether one sees this update of GHC as a breaking change

Technically probably yes, but I think we need to be realistic about what the alternative means.
You could ask for an exception. (It's somewhat of a formality; you're the Haskell experts, and Haskell packages tend to be not so critical fwiw)
