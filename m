From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-media-player: 1.12.0 -> 2.0.0, build with Qt6, clean up
Date: Mon, 15 Dec 2025 12:23:53 +0000
Message-ID: <469223.c3655337729@nixpkgs.nixlore.dev>
In-Reply-To: <469223@nixpkgs.nixlore.dev>
References: <469223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469223#issuecomment-3655337729
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We might need https://github.com/NixOS/nixpkgs/pull/465340/files#diff-a5bf3c637391ac6e929275db8cb9d34ac2a32b4c7ed3d3cc9650848d22f241d0 for darwin. Not sure if it's still relevant, ping @mio-19
> 
> Edit: it seems so, see [#470865 (comment)](https://github.com/NixOS/nixpkgs/issues/470865#issuecomment-3652530378)

see https://github.com/NixOS/nixpkgs/issues/470865#issuecomment-3655284915
only need to change postInstall.
I don't have a jellyfin server to test further. At least the interface asking for server address is working
