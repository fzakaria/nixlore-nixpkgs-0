From: "delliottxyz" <delliottxyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/resolved: resurrect extraConfig as a deprecated option
Date: Mon, 19 Jan 2026 10:31:22 +0000
Message-ID: <481484.c3767602238@nixpkgs.nixlore.dev>
In-Reply-To: <481484@nixpkgs.nixlore.dev>
References: <481484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481484#issuecomment-3767602238
X-GitHub-Login: delliottxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is there any config that cannot be expressed using `settings`?
> 
> Config that needs to work on all currently supported branches. Barring introspecting `options` or other magic ..
> 
> > That to me seems to be the only value of `extraConfig`.
> 
> It is. And it is no small value, once you go to larger deployments or wider range of use cases ... or overlays that are not part of nixpkgs.
> 
> > I don't particularly mind `extraConfig` existing, but the general feeling of the previous PR from those more competent than I was that it didn't need to exist.
> > Making breaking changes is the point of `unstable` (kinda?)?
> 
> This debate has been had many times in various shades. I do not wish to re-iterate it here in full. Let me just say that making breaking changes is not the only point in unstable, and the possibility should not be taken as invitation.
> 
> As it happens "those more competent" you mentioned happen to usually take the side of maintainer-convenience maximalism. Sometimes to the detriment of the wider ecosystem.
> 
> > Not sure we aim to support config evaluating on stable and unstable concurrently?
> 
> That's the beauty of having a programmable package manager: Not every use case needs to be predicted, as long as we follow basic rules about not unnecessarily breaking stuff.

Okay, cool. Thanks for getting back, pretty happy that most raised questions have been resolved.

I was kind of wondering if there was anything that required it being present permanently, but it seems like there is not.

So we keep `extraConfig` around for compat until after the 26.05 stable release, I suppose.
