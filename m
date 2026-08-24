From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs31: 31.1-rc1 -> 31.1
Date: Mon, 24 Aug 2026 21:30:25 +0000
Message-ID: <556042.c5401621305@nixpkgs.nixlore.dev>
In-Reply-To: <556042@nixpkgs.nixlore.dev>
References: <556042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556042#issuecomment-5401621305
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Should the top-level emacs aliases be updated to point to emacs31?
> > 
> > 
> > Not sure, since IIRC it rebuilds emacs lisp packages. This is not atypical to have lots of packages that break after a major release.
> 
> I think hydra does not build emacs packages anymore, right?

It does not, but the end users do :)
