From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flameshot: 13.3.0 -> 14.0rc1
Date: Mon, 04 May 2026 23:52:03 +0000
Message-ID: <507424.c4375428915@nixpkgs.nixlore.dev>
In-Reply-To: <507424@nixpkgs.nixlore.dev>
References: <507424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507424#issuecomment-4375428915
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed on portals. My first foray into Wayland was with Sway years ago, and I gave up on it then because I couldn't get portals work for screencasting. I'm convinced at this point that explicitly providing `config` for those is a must for better results, unless you use the giants like GNOME or KDE. Something like the above snippet might be of use, I prefer setting portals through a NixOS module.

That said, I'll take another look at the packaging when I can and see if and how it causes those issues for certain setups. Certainly would be good to address this sooner than later.
