From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [26.05] emacs: patch CVE-2026-108976
Date: Tue, 13 Oct 2026 15:32:21 +0000
Message-ID: <573455.c6149154038@nixpkgs.nixlore.dev>
In-Reply-To: <573455@nixpkgs.nixlore.dev>
References: <573455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573455#issuecomment-6149154038
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > And yet, from the point of view of Git, the context is the same, that's why cherry-picking the commit applied cleanly.
> 
> Really? My git cherry-pick fails. Since the contexts are obviously different, I would be surprised if your git cherry-pick succeeds.
> 
Possibly the doing of mergiraf in my setup.

> > At any rate, this particular commit is short lived; once Emacs 31.2 is released, it will be dropped. I don't think the difference matters much in this case.
> 
> Note that this PR is for the stable release 26.05. We probably will not bump its Emacs from 30 to 31, unless there are very good reasons. So this commit probably lives to the end-of-live of 26.05.

Proving my point :-) In a few months, it will not matter. But yes, I fumbled the Emacs 30 vs 31 for the stable release. Common mistake in my case, not warranting insinuating that I'm a piece of silicon running linear algebra functions ;-P
As I said, priceless. I'm tempted to make a t-shirt with it xDDD
