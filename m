From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Java LTS branches
Date: Sun, 21 Sep 2025 20:15:14 +0000
Message-ID: <445019.c3316237947@nixpkgs.nixlore.dev>
In-Reply-To: <445019@nixpkgs.nixlore.dev>
References: <445019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/445019#issuecomment-3316237947
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > I cant find it in search.nixos.org and assume the search is exhaustive
> > 
> > 
> > Nope, the search is not exhaustive.
> 
> search.nixos.org shows `temurin-bin` -- which is the same as `temurin-bin-21` (it just filters out the duplicate name)

Yes, aliases and nested package sets not marked with `recurseIntoAttrs` (or marked with `dontRecurseIntoAttrs`) are excluded from search. It's far from ideal. But that would have to be addressed/fixed in https://github.com/NixOS/nixos-search.
