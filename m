From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] haskellPackages: stackage LTS 24.16 -> LTS 24.19
Date: Wed, 26 Nov 2025 17:20:40 +0000
Message-ID: <460624.c3582400791@nixpkgs.nixlore.dev>
In-Reply-To: <460624@nixpkgs.nixlore.dev>
References: <460624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460624#issuecomment-3582400791
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to go ahead with the external interpreter PR within my two-week cycle, yes.

Before we merge it in here right now, we should consider whether we'd like to still backport this iteration to staging-25.11 or not. I think it could be a consideration only right now, even if we don't do it usually, because 25.11 is only in beta and the branches have not diverged much, yet. I'd only do it if the current rebuild doesn't give us any other regressions, though.

Even if we don't backport it, maybe we should still wait for the rebuild to finish. If that gives us a haskell-updates branch that is mostly mergeable right now, we should do that first and then merge the external interpreter immediately afterwards to start the next round.
