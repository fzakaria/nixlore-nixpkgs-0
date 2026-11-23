From: "kdeldycke" <kdeldycke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.click: 8.3.3 -> 8.4.2
Date: Mon, 23 Nov 2026 12:21:02 +0000
Message-ID: <544890.c7100918907@nixpkgs.nixlore.dev>
In-Reply-To: <544890@nixpkgs.nixlore.dev>
References: <544890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544890#issuecomment-7100918907
X-GitHub-Login: kdeldycke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Click is notoriously bad at backwards compatibility.
> 
> I'd like to emphasize this. Click updates need to pass through python-updates, where we test and gauge support and revert as needed.

Click has been stable in the past because it was neglected. That's why it appeared stable for a long time. I started contributing to Click 2 years ago and of course it introduced some instability, because it was poorly documented and was only pilling up small patches without refactors. Now it is way better and we have regular core contributors for Click to clean it up. If you find regressions, please submit issues! :)
