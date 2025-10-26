From: "iofq" <iofq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jj-fzf: 0.33.0 -> 0.34.0
Date: Sun, 26 Oct 2025 21:38:19 +0000
Message-ID: <455933.c3448943304@nixpkgs.nixlore.dev>
In-Reply-To: <455933@nixpkgs.nixlore.dev>
References: <455933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455933#issuecomment-3448943304
X-GitHub-Login: iofq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is an amendment to #448133, as changes in the upstream [jj-fzf](https://github.com/tim-janik/jj-fzf/tree/v0.34.0) project necessitate additional files added to the output derivation.
> > Additionally, I added the jj-fzf manpage files to the derivation. The manpages could be built from source using the projects Makefile, but to replicate it in nix would require a lot of patching and hacking that I did not deem worthwhile over just downloading the pre-built manpages from github release.
> 
> Thanks for working on this (upstream here), we've gotten reports that the Nix package of jj-fzf is broken.
> 
> I don't have a way to run/test the Nix installation rules, but from looking at the commit I'd guess that at least the version is broken. Can you elaborate on why Nix packages cannot simply do `make install DESTDIR=/somedir/`, just like packages with automake work? That way, `/somedir/` will contain everything that is interesting for a distribution.
> 
> Running `make install` is required to generate all files and check that all dependencies are in place. If that breaks, that usually indicates a missing dependency.

updated to leverage the Makefile, thanks for the push in the right direction!
