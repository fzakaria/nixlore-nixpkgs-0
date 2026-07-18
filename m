From: "notklea" <notklea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Moving `format` to `pyproject`
Date: Sat, 18 Jul 2026 18:26:43 +0000
Message-ID: <515974.c5012417798@nixpkgs.nixlore.dev>
In-Reply-To: <515974@nixpkgs.nixlore.dev>
References: <515974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515974#issuecomment-5012417798
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > [@notklea](https://github.com/notklea) isn't `__structuredAttrs` almost done? Ref: [#205690 (comment)](https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-4908758899)
> > 
> > 
> > I believe not, currently the default is `__structuredAttrs = false`, most derivations don't have it enabled, and there's still a few issues, so the idea as I understood it is to slowly start having packages use it?
> 
> Do you have any script that I can run to see if structuredAttrs isn't supported for python packages? Because I just use the one from [@Sigmanificient](https://github.com/Sigmanificient) which has a guide on how to use it here: [#205690 (comment)](https://github.com/NixOS/nixpkgs/issues/205690#issuecomment-4906733179)

I don't know anything about what it does, but AFAIK might make builds fail, or programs stop working, not sure..
