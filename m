From: "IanHollow" <IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox: 144.0 crashes on page load in `nsPNGEncoder::ConvertHostARGBRow` when favicons are enabled when official Homebrew builds unaffected on macOS 26 aarch64-darwin
Date: Fri, 24 Oct 2025 17:07:04 +0000
Message-ID: <453372.c3444111009@nixpkgs.nixlore.dev>
In-Reply-To: <453372@nixpkgs.nixlore.dev>
References: <453372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453372#issuecomment-3444111009
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> >     3. `gh clone nixos/nixpkgs`
> > 
> >     4. `gh pr checkout 454842` (it's another fix that is needed for successful `firefox` build right now)
> > 
> >     5. `nix-build . -A firefox`
> 
> `nix` and `nix-build` are in my path, but `gh` isn't.
> 
> Using `find` in the `/nix/` directory, I notice there's a `gh` package is in my "store". But how do I get at it?
> 
> Do I need to create a profile? If so, how do I do that?
> 
> Thanks in advance, @booxter. I'm a total novice at Nix.
> 

The gh command is the GitHub CLI. Here is the link to the website for the program https://cli.github.com
