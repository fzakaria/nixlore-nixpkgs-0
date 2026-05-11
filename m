From: "lilith-roth" <lilith-roth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yrba: init at 2.4.0
Date: Mon, 11 May 2026 11:54:26 +0000
Message-ID: <518130.c4420430984@nixpkgs.nixlore.dev>
In-Reply-To: <518130@nixpkgs.nixlore.dev>
References: <518130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518130#issuecomment-4420430984
X-GitHub-Login: lilith-roth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > With that a question then. Is it possible to have secondary package repositories in nixOS? Similar to having multiple apt or yum/dnf repositories on your system, like installing rpmfusion on Fedora for access to additional packages?
> > Because I know of two others who would like to set this up on their nixOS servers and me as well, so I wouldn't mind just maintaining a small repository that contains only this application for now.
> 
> the magic of Nix is they don't have to have a repository, they can use the same recipe you submitted by calling it with `pkgs.callPackage`. you can store the package recipe in your project's repo (but use `src = ./.;` to point the recipe to itself instead of refetching it over again).
> 
> my personal system config has examples of hosting packages: with [local](https://codeberg.org/acidbong/nixos/src/branch/master/pkgs/pyblocks) and [remote](https://codeberg.org/acidbong/nixos/src/branch/master/pkgs/hacksaw) source

Awesome! Thank you so much for sharing your knowledge and repositories.

I'll do exactly that then, incorporate your suggestions, and close this PR for now. Should the package ever get enough traction to justify submitting it to the repository, I'll make a new PR with what I've learned in the meantime.
