From: "nemith" <nemith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ibus march, mtune
Date: Sat, 14 Feb 2026 16:56:34 +0000
Message-ID: <474411.c3902172044@nixpkgs.nixlore.dev>
In-Reply-To: <474411@nixpkgs.nixlore.dev>
References: <474411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474411#issuecomment-3902172044
X-GitHub-Login: nemith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am seeing this same error.  I don't have any march/mtune options or any custom arch and I have no why my nix configuration decided to rebuild most of Gnome, but this error is still present. 

Edit: Most of gnome was being rebuilt because of gdb overlay i had to fix my darwin systems.  Removing that stopped the rebuild but I still think this is a valid issue.
