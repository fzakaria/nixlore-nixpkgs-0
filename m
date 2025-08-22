From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: fix build of packages maintained by me
Date: Fri, 22 Aug 2025 19:25:15 +0000
Message-ID: <432634.c3215383150@nixpkgs.nixlore.dev>
In-Reply-To: <432634@nixpkgs.nixlore.dev>
References: <432634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432634#issuecomment-3215383150
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay. Been doing lots of travelling.

> Even the automated script can't tell you which patch should be removed, right?

Huh good point. It sounds easy enough to build a srcOnly for each patch by removing it, but reporting multiple successes/failures per attribute looks like it's pretty incompatible with the way the script currently works. 
I'll need to simmer on that for a bit.

In the meantime, I added name attributes to each patch, basically taken from the PR titles. 
I wonder if it would make sense to use the issue/PR link as the name by default, which could push us a bit away from orphaned overrides.
