From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs31: 31.1-rc1 -> 31.1
Date: Tue, 25 Aug 2026 02:24:10 +0000
Message-ID: <556042.c5404249253@nixpkgs.nixlore.dev>
In-Reply-To: <556042@nixpkgs.nixlore.dev>
References: <556042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556042#issuecomment-5404249253
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > Should the top-level emacs aliases be updated to point to emacs31?
> > > 
> > > 
> > > Not sure, since IIRC it rebuilds emacs lisp packages. This is not atypical to have lots of packages that break after a major release.
> > 
> > 
> > I think hydra does not build emacs packages anymore, right?
> 
> It does not, but the end users do :)

You are right, my fault. I took your comment as meaning “if we bump `emacs` there’s gonna be a ton of rebuilds, so we should merge onto `staging` instead of `master`.” I completely missed the point.


Also, @jian-lin dixit:
> We should find and work with upstream to fix elisp packages broken by Emacs 31. Whether hydra builds elisp packages or not does not matter.

Crystal clear now.
