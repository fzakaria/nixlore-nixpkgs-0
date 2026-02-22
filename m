From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeipa: Add support for subUIDs and subGIDs
Date: Sun, 22 Feb 2026 19:25:04 +0000
Message-ID: <492892.c3941568643@nixpkgs.nixlore.dev>
In-Reply-To: <492892@nixpkgs.nixlore.dev>
References: <492892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492892#issuecomment-3941568643
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Got warnings earlier that the master branch was the wrong one, hopefully this is correct :)
> > 
> > 
> > I'm lost, why shouldn't this PR target the master branch?
> 
> Probably should? The CI bot was arguing about there being too many rebuilds / tests, but that was my understanding at first too. ( This is like my 4-5th attempt at this PR lol )

ohhhh it must be just because you are editing nsswitch.nix, I imagine that triggers a lot of builds
