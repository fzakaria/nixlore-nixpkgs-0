From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] actual-server: 26.9.0 -> 26.10.0
Date: Sat, 03 Oct 2026 01:25:37 +0000
Message-ID: <569583.c5964086320@nixpkgs.nixlore.dev>
In-Reply-To: <569583@nixpkgs.nixlore.dev>
References: <569583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569583#issuecomment-5964086320
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm unsure why, but nixpkgs-review-gha still is running for linux: https://github.com/iedame/nixpkgs-review-gha/actions/runs/37065827651
> 
> darwin built correctly.

I'd probably kill it and restart it honestly. electron wasn't cached on master when we started and my initial builds failed trying to build multiple electrons. It's cached now.

I'm actually re-running mine now since I realized we could bump to nodejs 24. Upstream did so in 26.9.0.
