From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Darwin "Broken" packages
Date: Mon, 02 Nov 2026 17:33:07 +0000
Message-ID: <580596.c6583846237@nixpkgs.nixlore.dev>
In-Reply-To: <580596@nixpkgs.nixlore.dev>
References: <580596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/580596#issuecomment-6583846237
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 5\. Maybe [libtorrent-rasterbar 1.2](https://github.com/NixOS/nixpkgs/blob/87b9ac2222eeaa4a9986868f38bdec16aec28d00/pkgs/by-name/li/libtorrent-rasterbar-1_2_x/package.nix#L99) as well?

I just tried it. Something upstream of it is actually broken.

If you're using it, consider migrating off. Broken, old, and no maintainers makes it a candidate for removal.
