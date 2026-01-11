From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waydroid: use waydroid-nftables by default also if kernel.version >= 6.17
Date: Sun, 11 Jan 2026 00:10:06 +0000
Message-ID: <466473.c3733716101@nixpkgs.nixlore.dev>
In-Reply-To: <466473@nixpkgs.nixlore.dev>
References: <466473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466473#issuecomment-3733716101
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> upstream added that boolean in the first place because defaulting to nf tables didn't work for many distributions.

Perhaps that was due to other distrobutions not guarenteeing the avaliability of the package? (`pkgs.nftables` or `pkgs.iptables` respectively)

I have yet to find a circumstance where `waydroid-nftables` fails.
