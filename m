From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vscode-diff-nvim: 1.6.2 -> 2.0.0-next.17
Date: Sat, 13 Dec 2025 16:44:10 +0000
Message-ID: <469866.c3649609803@nixpkgs.nixlore.dev>
In-Reply-To: <469866@nixpkgs.nixlore.dev>
References: <469866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469866#issuecomment-3649609803
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > > 2.0.0-next.3 is a pre-release, so we should not bump it until a stable version is released
> > > > 
> > > > 
> > > > Something I've not looked into, but wonder if nixpkgs-update has/needs support for detecting pre-release tags and an option for opting in/out of treating them as valid.
> > > 
> > > 
> > > I think this is not a valid semver pre-release version, so nixpkgs-update confused it with a stable version
> > 
> > 
> > Yeah, looks like it's not part of the list for pre-release tags to match on https://github.com/nix-community/nixpkgs-update/blob/df4530ee17e8a0d88641aaa26b2cf97976de5608/src/Version.hs#L121
> 
> It is valid [according to the semver spec](https://semver.org/#spec-item-9).

I agree, I was looking at the docs and didn't see anything that specified a restriction on the name. Should probably be updated in nixpkgs-update to be more lenient on what qualifies as pre-release. I have never worked with haskell before but maybe it'd be a quick change for @ryantm or @zowoq ?
