From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.10 -> LTS 24.12
Date: Mon, 13 Oct 2025 10:59:16 +0000
Message-ID: <445213.c3396997119@nixpkgs.nixlore.dev>
In-Reply-To: <445213@nixpkgs.nixlore.dev>
References: <445213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445213#issuecomment-3396997119
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am handing over to wolfgangwalther as my two weeks are up. I didn't achieve much (or rather anything) as I apologized elsewhere. I think the branch is nearly ready for merge however we are still waiting for hydra to finish a recent set rebuild and thus have been flying blind for the last few days.

Alright. I have looked into things, and my plan for the next two weeks is to achieve the following:
- I'm hoping we can merge this PR this week and start the next cycle. Would like to do the following before merge:
  - [x] HLS
  - [x] cvc4 (CMake 4 issue, which can probably be fixed on master, too)
  - [x] #450870
  - [x] #450225
  - [x] #449093
  - [x] #444083
  - [x] Run unbreak.nu
- We have exactly 1 month (2025-11-14) until changes on staging won't make it into 25.11 anymore. Given that this cycle is already going for 3 weeks, I assume we will only be able to get one more cycle on top of this one in.
- On the compiler side, I would like to further simplify our bootstrap via:
  - #444249
  - #440976
- Once the above is done, do #440774
- Finish #441204
- Help progress #445672 - hopefully we can merge this before branch-off, because it should fix TemplateHaskell in pkgsStatic, too.
