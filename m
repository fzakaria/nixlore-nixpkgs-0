From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.38 -> Nightly 2026-09-13; ghc: 9.10.3 -> 9.12.5-rc3
Date: Fri, 22 May 2026 21:48:05 +0000
Message-ID: <521260.c4522913229@nixpkgs.nixlore.dev>
In-Reply-To: <521260@nixpkgs.nixlore.dev>
References: <521260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521260#issuecomment-4522913229
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> re-set the target branch of this PR [and] the GitHub UI does[...] register that the merged-in commits are already in staging

Wait what? TIL! That's great.

> since you know more about everything regarding this, what do you think of this idea? Presumably, it'd best be a separate workflow from the merge workflow as well.

Not a separate workflow, but a separate job in the same workflow, I'd say - see #523160.
