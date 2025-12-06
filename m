From: "andrew-isakov" <andrew-isakov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nix-store-2.33pre20251107_479b6b73
Date: Sat, 06 Dec 2025 17:47:24 +0000
Message-ID: <468358.c3620811845@nixpkgs.nixlore.dev>
In-Reply-To: <468358@nixpkgs.nixlore.dev>
References: <468358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468358#issuecomment-3620811845
X-GitHub-Login: andrew-isakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


devenv-1.11.2 -> devenv-nix-2.30.4 -> nix-2.33pre20251107_479b6b73

I think this is where you need to tweak it for nixpkgs@master.
https://github.com/NixOS/nixpkgs/blame/82c3e3342259a059f59d31f5c46b818166610f81/pkgs/by-name/de/devenv/package.nix#L20
-> 2.32.4. 
I'll try it from the morning.
@sandydoo
