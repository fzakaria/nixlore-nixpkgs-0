From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: mpv
Date: Sun, 01 Feb 2026 11:13:51 +0000
Message-ID: <485876.c3830896760@nixpkgs.nixlore.dev>
In-Reply-To: <485876@nixpkgs.nixlore.dev>
References: <485876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485876#issuecomment-3830896760
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can try changing the inputs to master and pushing to the PR to see if that fixes the mac tests yes.

I have it running now, I will inform you as to the result. Im a little scared I am about to miss the cache for everything though, so we will have to see if github action can handle that.

I did not see those PRs as I was searching for mpv. I should have probably checked for swift too.

> Accessing the logs requires authentication btw.

Sorry, my bad

Edit: I did indeed miss the cache on several, but not all, the things. Im going to go do something else, will update in a few hours whenever this is done.

I dont know if you can see the currently running test or not or if you have to be authenticated for that too, but if you can you have the same view I do of it building.

If it builds I will close this. Thank you for the quick response!


Edit: nushell is failing on master but I think mpv works? Will have to disable the nushell test and try again.
