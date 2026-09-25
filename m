From: "DADA30000" <DADA30000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: linuxKernel.packages.linux_7_2.nvidia_x11
Date: Fri, 25 Sep 2026 19:31:07 +0000
Message-ID: <554125.c5838370215@nixpkgs.nixlore.dev>
In-Reply-To: <554125@nixpkgs.nixlore.dev>
References: <554125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554125#issuecomment-5838370215
X-GitHub-Login: DADA30000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > this issue exists for a month now, why no one makes the backport?
> > > 
> > > 
> > > I'm still new to NixOS and Nix so not me for sure, while I think you could check if there's a issue for updating Nvidia driver as a whole because it's why this issue exists when I used the manually select driver fix method. I later checked Nvidia's site to see if it was the same as the stable release, it was
> > 
> > 
> > nope, this is the main issue for this, and there are no other PRs/issues, this was more of a question to maintainers [@Kiskae](https://github.com/Kiskae) [@edwtjo](https://github.com/edwtjo) one of them replied with the fix (that should be backported), and have not made a PR for a month now... for some reason?
> 
> The reason I'm personally unlikely to backport nvidia drivers unless there are CVEs is because the libraries and kernel driver are very intertwined. So if we backport the driver then a user that is on stable suddenly gets errors after doing a nixos upgrade.
> 
> And since you always have the option of using an older linux kernel or manually overriding the driver itself I personally err on the side of keeping nixos-stable stable.
> 
> Solving this issue will require a method to keep the nvidia libraries stable, even if the underlying nixos generation has swapped to a newer driver.

maybe just update the beta or latest driver? and keep the production and stable as is
