From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.vscode-diff-nvim: 1.6.2 -> 2.0.0-next.17
Date: Sat, 13 Dec 2025 16:26:09 +0000
Message-ID: <469866.c3649586184@nixpkgs.nixlore.dev>
In-Reply-To: <469866@nixpkgs.nixlore.dev>
References: <469866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469866#issuecomment-3649586184
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > 2.0.0-next.3 is a pre-release, so we should not bump it until a stable version is released
> > > 
> > > 
> > > Something I've not looked into, but wonder if nixpkgs-update has/needs support for detecting pre-release tags and an option for opting in/out of treating them as valid.
> > 
> > 
> > I think this is not a valid semver pre-release version, so nixpkgs-update confused it with a stable version
> 
> Yeah, looks like it's not part of the list for pre-release tags to match on https://github.com/nix-community/nixpkgs-update/blob/df4530ee17e8a0d88641aaa26b2cf97976de5608/src/Version.hs#L121

It is valid [according to the semver spec](https://semver.org/#spec-item-9).
