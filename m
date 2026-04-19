From: "greydot" <greydot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shadps4: 0.13.0 -> 0.15.0, shadps4-qtlauncher: init at 224
Date: Sun, 19 Apr 2026 21:38:34 +0000
Message-ID: <474696.c4276874687@nixpkgs.nixlore.dev>
In-Reply-To: <474696@nixpkgs.nixlore.dev>
References: <474696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474696#issuecomment-4276874687
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Weird, I can't reproduce that segfault, both run fine for me on Wayland
> 
> Oh that's most curious. I use this [nixpkgs code](https://github.com/greydot/nixpkgs/tree/nixos-unstable-shadps4), the most recent `nixos-unstable` at the moment plus the two of your commits cherry-picked on top.
> 
> KDE+Wayland setup.

Ok I built shadps4-qt from git using their supplied shell.nix and it works just fine, both the latest master commit and `v224` tag. I'll dig this further.
