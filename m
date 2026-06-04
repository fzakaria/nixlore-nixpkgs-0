From: "FatBoyXPC" <FatBoyXPC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fosrl-pangolin: allow edition to be overridden
Date: Thu, 04 Jun 2026 15:19:11 +0000
Message-ID: <526560.c4623537151@nixpkgs.nixlore.dev>
In-Reply-To: <526560@nixpkgs.nixlore.dev>
References: <526560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526560#issuecomment-4623537151
X-GitHub-Login: FatBoyXPC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am just unwilling to (indirectly) maintain the enterprise edition

I fully expect a "no" to this, but figured I'd throw it out there: would you be willing to compromise on this if I were to override the maintainers in my PR and keep you out of it? I'll even contact the other maintainer and see how he feels about it. 

The only reason I attempted to add another package is that I'm fairly new to nix and having already had a package it would have been easier for me to swap the package in `services.pangolin.package`, but this endeavor did show me how easy it would be to do on my own.

Even if this were to remain a package it's not like we'd get the benefit of it being of caching since it's unfree, so regardless, I'm going to have to build it.

> It will likely require more changes than this, since EE adds features such as pangolin ssh

This is one of two features I was wanting to play with. _Currently_ are there changes needed for this? I assume not as the same `run set:oss` vs `run set:enterprise` is the only real difference?

> Yes, that's what the deletion suggestions were for :))

I thought so, as I noticed you didn't also suggest to delete the `edition` input I added! I just like clarity :)

I'll get the changes made and pushed up later today. I'm going to have to go find the commit conventions doc again :sweat_smile:
