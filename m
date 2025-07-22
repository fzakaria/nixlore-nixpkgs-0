From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hypr*,aquamarine,xdg-desktop-portal-hyprland: build using gcc15
Date: Tue, 22 Jul 2025 11:04:51 +0000
Message-ID: <427418.c3102248096@nixpkgs.nixlore.dev>
In-Reply-To: <427418@nixpkgs.nixlore.dev>
References: <427418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427418#issuecomment-3102248096
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> CI failures stem from `pkgs/top-level/all-packages.nix` where some of the hypr* packages have a stdenv override in their respective callPackage. Not sure if we should just override stdenv there for everything, unlike this approach. @JohnRTitor what do you think?

oh of course that's where hyprland using gcc15 was hiding :P

Since some of the hypr* packages had `gcc14Stdenv` in them I got a bit confused lol

I can force push this to use that approach for all the packages instead?
