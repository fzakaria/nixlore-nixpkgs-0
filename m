From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/steam: cursor theme is not passed through to steam
Date: Wed, 27 Aug 2025 06:54:51 +0000
Message-ID: <437281.c3226993089@nixpkgs.nixlore.dev>
In-Reply-To: <437281@nixpkgs.nixlore.dev>
References: <437281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437281#issuecomment-3226993089
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steam is the only one I've found, I suppose it could potentially be fhs related?

it's not xwayland's fault, otherwise it'd be way more apps affected. (and for one, Spotify which I force to use xwayland behaves just fine, and two, I'm almost positive that this occurs in the xorg session of gnome too, I can double check when I'm back at my PC if you like) 

I can try to bisect the issue as well
