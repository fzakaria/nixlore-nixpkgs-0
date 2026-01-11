From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waydroid: use waydroid-nftables by default also if kernel.version >= 6.17
Date: Sun, 11 Jan 2026 00:02:47 +0000
Message-ID: <466473.c3733707246@nixpkgs.nixlore.dev>
In-Reply-To: <466473@nixpkgs.nixlore.dev>
References: <466473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466473#issuecomment-3733707246
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > To clarify, this PR does not change whether the system uses nftables, only the waydroid package.
> 
> Is that package compatible with both iptables and nftables configs? I so I would just set nftables as the default and remove the iptables variant entirely.

AFAIK, no, it's one or the other, because it's a boolean that gets set in the script to use iptables or nftables. IIUC upstream added that boolean in the first place because defaulting to nf tables didn't work for many distributions.
