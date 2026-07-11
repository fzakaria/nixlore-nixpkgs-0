From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arandr: fix build
Date: Sat, 11 Jul 2026 13:42:12 +0000
Message-ID: <540391.c4946253883@nixpkgs.nixlore.dev>
In-Reply-To: <540391@nixpkgs.nixlore.dev>
References: <540391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540391#issuecomment-4946253883
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Done :)
> 
> Thanks!
> 
> > LGTM. Not sure if making an external network call to Gento is better than adding a local patch but both works.
> 
> I think in general it's [preferred not to vendor patches (if they are merged upstream)](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#vendoring-patches), and only use patches in tree when it's for something that specifically affects nixpkgs?

Yes. Basically we try to avoid it when possible, and fetch them other places from. I tried to find the current manpage patch elsewhere, but it seems very nix specific :) Thanks for the merge
