From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql: out-of-cycle minor releases
Date: Tue, 03 Mar 2026 20:51:35 +0000
Message-ID: <496297.c3993469478@nixpkgs.nixlore.dev>
In-Reply-To: <496297@nixpkgs.nixlore.dev>
References: <496297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496297#issuecomment-3993469478
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It really makes no sense to hard block this PR with a CI failure due to the number of rebuilds here. I could just split these updates up in separate PRs and limit the rebuilds for `postgresql` to 700 that way - but merging two PRs that way is not going to make a difference to anyone except CI.

It's really annoying that the number of rebuilds for these updates oscillates around 1000. Two weeks ago, the count was slightly below 1000, so didn't fail the job - now it's slightly above. I intend to just merge this despite the CI failure once I completed my testing, there is no point in keeping a PostgreSQL version with known regressions on master for a few weeks until the next staging cycle hits.
