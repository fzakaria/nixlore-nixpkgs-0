From: "a4blue" <a4blue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stash: 0.29.1 -> 0.31.1
Date: Thu, 13 Aug 2026 21:03:24 +0000
Message-ID: <510274.c5286363714@nixpkgs.nixlore.dev>
In-Reply-To: <510274@nixpkgs.nixlore.dev>
References: <510274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510274#issuecomment-5286363714
X-GitHub-Login: a4blue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for sticking with this across three attempts, and sorry for the volume of comments. The pnpm migration itself is sound and I have no objection to the overall shape, most of what follows is cleanup.
> 
> One structural point: `frontend` should move back inside `buildGoModule (finalAttrs: let ... in ...)` where it was before, so it can read `finalAttrs` for `version`, `src` and `gitHash`. As it stands, `stash.overrideAttrs` changing these updates the go binary but silently leaves the frontend built from the old ones.
> 
> My comments on lines 17-18 and 22 of `update.sh` need to be applied together, since either one on its own leaves the script broken.
> 
> Unrelated to the review: I would be happy to help maintain this. Would you mind adding me? Otherwise I will open a separate PR once this lands.

You can gladly Support, your review was quite Amazing :)
I would rather like to have a seperate PR for this, since this already takes too long :)

I have applied all your Suggestions and Locally everything build fine, but now on my server it does not want to build, if you have a moment to review it i would be happy
