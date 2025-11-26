From: "DerRockWolf" <DerRockWolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish: Some completions are broken since 4.2.0
Date: Wed, 26 Nov 2025 19:54:43 +0000
Message-ID: <462025.c3583001500@nixpkgs.nixlore.dev>
In-Reply-To: <462025@nixpkgs.nixlore.dev>
References: <462025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462025#issuecomment-3583001500
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > programs.fish.interactiveShellInit = ''
> >       set -p fish_complete_path ${config.programs.fish.package}/share/fish/completions
> >     '';
> 
> That workaround had the side effect for me that autocompletion for "just" recipes with arguments were broken in graphical terminals like konsole or ghostty. It does work when logging in per ssh to the same host.

How does it behave when you do `set -a` instead of `-p`? Maybe there are multiple completion functions for `just` 🤔
