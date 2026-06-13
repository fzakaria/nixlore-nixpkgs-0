From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Qubes packages (Its alive!)
Date: Sat, 13 Jun 2026 05:56:23 +0000
Message-ID: <341215.c4697674039@nixpkgs.nixlore.dev>
In-Reply-To: <341215@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215#issuecomment-4697674039
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Would it be best to split this pr into smaller prs (eg. has been done many times before in nix)? Just to help improve the situation. I can help get the movement on the smaller prs.
> 
> It makes too little sense, because you NEED most of this stuff just to get it to work. I have updated it to the latest nixpkgs version in [CertainLach/nixos-qubes](https://github.com/CertainLach/nixos-qubes?rgh-link-date=2026-06-12T21%3A21%3A29Z) with the LLM assistance, but this is really hard to finish the things I want to finish until we can make it a less moving target, or if there would be someone else other than me maintaining this stuff.

Yes it does make sense if you split it up into smaller pr's then later you can add support for it when all of the packages are merged. The reason I suggested this is because it would be easier/reduces the churn on reviewers reviewing a big pr. Like you can split some of the packages/module options in seperate pr's.
