From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport release-26.05] buildbox: 1.4.11 -> 1.4.13
Date: Fri, 17 Jul 2026 22:26:11 +0000
Message-ID: <540807.c5008068254@nixpkgs.nixlore.dev>
In-Reply-To: <540807@nixpkgs.nixlore.dev>
References: <540807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540807#issuecomment-5008068254
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The commit you reference goes from 11 to 13, but the patch you submitted goes from 6 to 13.
> 
> This means that there is commit missing that goes from 6 to 11.
> 
> > Manual backport to release-26.05, of #539635, because the bot-based backport failed.
> 
> The automated backport failed, because the update does not apply cleanly without the intermediate commit.

Right, I'm not sure how to fix this then.

It's been an issue since 26.05 was released, and before that it worked fine.

I guess I need to adjust the commit to go from 11 to 13, right?
