From: "kristoff3r" <kristoff3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> {0.11.1, 0.12.2, 0.13.1}
Date: Fri, 27 Feb 2026 23:20:22 +0000
Message-ID: <476455.c3975683687@nixpkgs.nixlore.dev>
In-Reply-To: <476455@nixpkgs.nixlore.dev>
References: <476455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476455#issuecomment-3975683687
X-GitHub-Login: kristoff3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thanks for working on this! I tested it on X11, but it needed a few tweaks:
> > extra `buildInputs` needed to build successfully:
> > ```nix
> >       ++ lib.optional (stdenv.hostPlatform.isLinux && !withWayland) [
> >         xorg.libX11.dev
> >         xorg.libXrandr.dev
> >         xorg.libxcb
> >       ]
> > ```
> 
> the xorg package set is deprecated: #479724

Ah ok, I tested by copying the derivations to my local config which is running on 25.11
