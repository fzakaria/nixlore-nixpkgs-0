From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: add AGENTS.md and symlink CLAUDE.md
Date: Thu, 16 Jul 2026 18:09:01 +0000
Message-ID: <534657.c4995118946@nixpkgs.nixlore.dev>
In-Reply-To: <534657@nixpkgs.nixlore.dev>
References: <534657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534657#issuecomment-4995118946
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@fzakaria:
> For those that are so ideological; why do you use NixOS? There is a project and distro that aligns with that belief & ideology (Guix). NixOS isn't GNU NixOS and neither is Nixpkgs AFAIK.
> 
> I ask this in pure-openness. I saw some comments about some believe so much in free-software and they use Emacs / GNU but here there is a choice.
> 
> Like going to a steakhouse as a Vegan and asking for a different menu. Sure you could do that... but why subject yourself to that friction?

I would actually argue the opposite.  Nixpkgs is accommodating to unfree software (which it should be), but is built around free software.  A quick search for the phrase `lib.licenses.gpl` (which represents one of the more restrictive free licenses) in `pkgs/` gives ~9k hits.  The same search for `lib.licenses.mit` gives ~15k hits.  Compare that to a search for `unfree` (which also matches `unfreeRedistributable` and any other use of the phrase "unfree"), which appears ~1.9k times.  I'm sure these numbers aren't perfect, but the point is that if Nixpkgs is a steakhouse, free packages are the steaks and unfree software are the sides and all those sides are topped with the sweet sauce of *all* the Nix code used to generate them being free.  Also, at the moment, NixOS is still GNU/Linux (or, as I've recently taken to calling it, GNU+Linux) by default, as it uses GNU corelibs and coreutils unless you actively switch it on your system.
