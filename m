From: "N4CH723HR3R" <N4CH723HR3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetube: fix wayland ozone flags
Date: Sun, 11 Jan 2026 21:19:24 +0000
Message-ID: <478906.c3735886390@nixpkgs.nixlore.dev>
In-Reply-To: <478906@nixpkgs.nixlore.dev>
References: <478906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478906#issuecomment-3735886390
X-GitHub-Login: N4CH723HR3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thank you! Looks good and works fine. But why do we set it to wayland now instead of removing the flag and let it default to auto?

because the user told us with $NIXOS_OZONE_**WL** that they want wayland. this helps with setups where ozone for some reason still chooses X11. we could also just remove the flags, but it caused coredumps for me back when i tested it for some reason and this fixed it.
