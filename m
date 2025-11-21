From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git.hq.sig7.se blocks connections due to overly strict rate limits
Date: Fri, 21 Nov 2025 18:01:40 +0000
Message-ID: <463147.c3564092295@nixpkgs.nixlore.dev>
In-Reply-To: <463147@nixpkgs.nixlore.dev>
References: <463147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463147#issuecomment-3564092295
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you explain why?
> Any other downsides?

We are just working around that upstream doesn't really want that we can consume the software.

It also makes someone reliant to keep that up and running. Maybe that method also gets blocked in the future by upstreams unreasonable expectations.

Normally we don't accept third party mirrors as it is just not reliable source long term. It surely works now but what in 6 months? Do we maybe hop to the next mirror? That is not that easy to review. Also it would make it easier to sneak in somewhere something unexpected with an update if many packages would do that.

> Sure, we would loose the convenience of the update bot, but a lot of packages don't have that anyway.

But a big chunk has that and we should be working in a direction that more and more packages have that.

> They are not interested in that.

I say they don't want that people can use their software freely.
