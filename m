From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/waydroid: use waydroid-nftables by default also if kernel.version >= 6.17
Date: Sat, 10 Jan 2026 22:15:27 +0000
Message-ID: <466473.c3733618735@nixpkgs.nixlore.dev>
In-Reply-To: <466473@nixpkgs.nixlore.dev>
References: <466473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466473#issuecomment-3733618735
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, you are right but switching iptables to nftables per default could be a bit invasive change. 😅

To clarify, this PR does not change whether the system uses nftables, only the waydroid package.

As for the other PR, (https://github.com/NixOS/nixpkgs/pull/477049) yes, it definately might break stuff, but it will be necessary someday anyway, and my guess is that `iptables-nft` is still avaliable.
