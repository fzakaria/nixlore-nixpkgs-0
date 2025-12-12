From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: boost187 -> boost189
Date: Fri, 12 Dec 2025 12:47:38 +0000
Message-ID: <460515.c3646351120@nixpkgs.nixlore.dev>
In-Reply-To: <460515@nixpkgs.nixlore.dev>
References: <460515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460515#issuecomment-3646351120
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest release is 1.90, so it probably makes sense to package and bump to that instead. I am generally in favour of bumping the default Boost version and cleaning up as many of the old versions we have as possible, but they are quite breaking-change-happy, so a bump in the default will go much smoother if someone is interested enough to join the Staging Matrix room and actively triage the regressions during `staging-next` to follow the Algorithm (check for upstream releases that fix it; failing that check for merged but unreleased upstream fixes to fetch; failing take a patch from another distro or upstream PR or write and submit one; failing that consider whether the package is in a good maintenance state upstream/downstream and whether it seems particularly load-bearing or valuable; if it is, pin the dependency for now; if not, consider dropping it or marking it broken to see if anyone cares).

Unfortunately I haven't the time to commit to that right now. If you're interested, @gepbird, there should be no fundamental obstacle. (And of course we could get lucky and have there be no breaking changes with a large breaking impact across the gap being bumped; spot-checking a few of the most load-bearing users should be indicative of that. cc @LordGrimmauld who has a thing to query dependency graphs for this.)
