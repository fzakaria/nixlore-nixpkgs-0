From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: stackage LTS 24.25 -> LTS 24.26
Date: Tue, 06 Jan 2026 08:35:11 +0000
Message-ID: <475278.c3713694808@nixpkgs.nixlore.dev>
In-Reply-To: <475278@nixpkgs.nixlore.dev>
References: <475278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475278#issuecomment-3713694808
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yesterday, my spot in the rotation started. In theory, I'm taking over from @maralorn, in practice it looks like @sternenseemann had a four week shift.

I have not looked into things much, yet, but there are a few build failures in the report that we have to look up. The musl stuff seems to be a staging-thing, not related to haskell. Other than that, we will have some gcc 15 fixes to do, IIRC. At first glance, it looks like this cycle will be mostly about stabilizing things.
