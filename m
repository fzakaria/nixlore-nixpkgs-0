From: "MuntasirSZN" <MuntasirSZN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dankcalendar: init at 1.6.1
Date: Fri, 25 Sep 2026 16:20:20 +0000
Message-ID: <556440.c5835705990@nixpkgs.nixlore.dev>
In-Reply-To: <556440@nixpkgs.nixlore.dev>
References: <556440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556440#issuecomment-5835705990
X-GitHub-Login: MuntasirSZN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > @Th1nkK1D can we expect a nixos module also? 🥲
> > > 
> > > 
> > > Why do you need a module? Just add it to your systemPackages? Seems to work fine for me.
> > 
> > 
> > Isnt dcal a daemon? @marcusramberg
> 
> the daemon starts automatically when you start the calendar app, but yeah, maybe it would be useful to have it as a user service too?

Yes @marcusramberg because that is the preferred way (see dcal repo nix flake code)
