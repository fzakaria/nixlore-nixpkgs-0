From: "Vo1dSh4d0w" <Vo1dSh4d0w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vo1ded-panel: init at 1.0.0
Date: Wed, 17 Sep 2025 20:00:41 +0000
Message-ID: <443840.c3304394239@nixpkgs.nixlore.dev>
In-Reply-To: <443840@nixpkgs.nixlore.dev>
References: <443840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443840#issuecomment-3304394239
X-GitHub-Login: Vo1dSh4d0w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh wait, this is your own personal package. I'm not sure if this is a good fit for Nixpkgs. If you take a look at the [contribution guidelines](https://github.com/NixOS/nixpkgs/tree/master/pkgs?rgh-link-date=2025-09-17T19%3A54%3A37Z#quick-start-to-adding-a-package):
> 
> > * Is the package ready for general use? We don't want to include projects that are too immature or are going to be abandoned immediately. In case of doubt, check with upstream.
> 
> This package is, as far as I can tell, only used by you, has a total of six commits, and no stars at all. It is not very clear that it has value being added to Nixpkgs.
> 
> > * Does the project have a clear license statement? Remember that software is unfree by default (all rights reserved), and merely providing access to the source code does not imply its redistribution. In case of doubt, ask upstream.
> 
> It does not, but since you are the author you can declare it.
> 
> > * How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories. Library packages should have at least one dependent.
> 
> As seen above, it does not look like other people use this package.
> 
> > * Is the software actively maintained upstream? Especially packages that are security-critical, rely on fast-moving dependencies, or affect data integrity should see regular maintenance.
> 
> It was last updated 3 months ago. For a widget that's probably fine I'd guess
> 
> > * Are you willing to maintain the package? You should care enough about the package to be willing to keep it up and running for at least one complete Nixpkgs' release life-cycle.
> 
> Unclear.
> 
> So unfortunately I do not think this is in a good position to be merged, regardless of the quality of the implementation in Nixpkgs.

I see, I will try to submit it to nixpkgs once it's further and definitely ready for general use. Thanks for your review!
