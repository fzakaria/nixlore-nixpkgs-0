From: "ashleyghooper" <ashleyghooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etlegacy-unwrapped: cleanup, remove obsolete things, restore `fakeGit`
Date: Tue, 30 Sep 2025 07:32:30 +0000
Message-ID: <445740.c3350397554@nixpkgs.nixlore.dev>
In-Reply-To: <445740@nixpkgs.nixlore.dev>
References: <445740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445740#issuecomment-3350397554
X-GitHub-Login: ashleyghooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I understood that you can build but not play your new package (the subject of this PR), but I was curious whether the older package also had the same result if you compiled it for i686.

My reasoning was that if the current version in nixpkgs doesn't work on your machine when built for i686, then it's less of an issue if the PR version doesn't work for i686. If the current nixpkgs version works on your machine and the PR doesn't, then we would appear to have a regression.

edit: both the current nixpkgs version and the PR version work on my machine with X11.
