From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qq: fix update.sh
Date: Sat, 23 Aug 2025 17:06:34 +0000
Message-ID: <436230.c3217180668@nixpkgs.nixlore.dev>
In-Reply-To: <436230@nixpkgs.nixlore.dev>
References: <436230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436230#issuecomment-3217180668
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This PR doesn't actually do anything other than add you as a maintainer.
> 
> 
> 
> I got the error: 'convert' is not a recognized command when running the script
> 
> 

The `nix hash convert` subcommand has been available for a long time. Also, the `to-base64` subcommand has been considered deprecated for just as long. What version of Nix are you on (what's the output of `nix --version`)?
