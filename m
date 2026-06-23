From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cockatrice: build with server
Date: Tue, 23 Jun 2026 21:27:28 +0000
Message-ID: <519078.c4783611890@nixpkgs.nixlore.dev>
In-Reply-To: <519078@nixpkgs.nixlore.dev>
References: <519078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519078#issuecomment-4783611890
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Why is this an optional per default off flag and not just turned on all the time?
> 
> 
> 
> Could also do that I guess, I was just trying to keep things close to what the original package authors intended. Would you prefer to always have the server build aswell @evanjs?
> 
> 
> 
> > No idea what's required for [proper server configuration](https://github.com/Cockatrice/Cockatrice/wiki/Setting-up-Servatrice), but I'm getting errors when trying to register users.
> 
> 
> 
> I haven't tried messing with server configuration either, but I can connect to the default server without any problems.

If this were something like Gentoo, I'd say false by default makes sense.

But since we can rely on Hydra to compile things for users ahead of time, enabling the server by default makes sense to me for NixOS.
