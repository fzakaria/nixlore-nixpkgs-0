From: "eleinah" <eleinah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwig-studio6: init at 6.0
Date: Mon, 23 Mar 2026 19:23:54 +0000
Message-ID: <498922.c4113141388@nixpkgs.nixlore.dev>
In-Reply-To: <498922@nixpkgs.nixlore.dev>
References: <498922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498922#issuecomment-4113141388
X-GitHub-Login: eleinah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Shouldn't the existing bitwig-studio package become version 6, and then a new bitwig-studio5 package be created?
> > 
> > 
> > If I understand the changes to all-packages.nix correctly that is exactly what this PR does :)
> 
> Yeah, I wasn't understanding the linting error correctly.

If I'm reading and understanding it correctly, it's looking for `pkgs/by-name/bi/bitwig-studio6/package.nix` and `pkgs/by-name/bitwig-studio6-unwrapped/package.nix` which don't exist. Adding those should get this on track right?

Please correct me if I'm misunderstanding - I'm still new around here.
