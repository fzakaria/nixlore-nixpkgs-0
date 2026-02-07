From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokendiff: init at v0.1.1
Date: Sat, 07 Feb 2026 16:40:36 +0000
Message-ID: <486627.c3864805708@nixpkgs.nixlore.dev>
In-Reply-To: <486627@nixpkgs.nixlore.dev>
References: <486627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486627#issuecomment-3864805708
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think you're wrong about the age or current users, but I don't really see that as a problem tbh since the rest of the items you point out don't necessarily apply imo.

> With one star and no activity for 2 months after the initial batch of commits, I'm not sure this should be added to nixpkgs:
> 
> [`master`/pkgs/README.md#quick-start-to-adding-a-package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package)
> 
> > Is the package ready for general use? We don't want to include projects that are too immature or are going to be abandoned immediately. In case of doubt, check with upstream.

The package worked great for me and does what it says it does. It looks to be functionally mature (maybe complete), having a tight scope, good libraries enables things like this.

> > How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small.

This is a diff tool, so not niche. It is new and relatively unknown maybe but doesn't mean its niche. It worked really well when I used it for a diff that was a couple of words in a mostly unchanged markdown file. Better than difftastic and default jj diff.
 
> > Is the software actively maintained upstream?

No indication otherwise.

> Not closing this PR outright, but forking the project to add a `default.nix`/`flake.nix` would probably be a better idea than this.

I'd like to get into nixpkgs so others can use it easily, we are pretty proud of having the largest up-to-date package set and this is a really nice utility imo.
