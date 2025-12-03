From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/waydroid: waydroid fails to start on latest nixpkgs unstable
Date: Wed, 03 Dec 2025 18:32:05 +0000
Message-ID: <459520.c3608251416@nixpkgs.nixlore.dev>
In-Reply-To: <459520@nixpkgs.nixlore.dev>
References: <459520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459520#issuecomment-3608251416
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Since waydroid with nftables always work maybe we can enable nft by default?

I haven't tested that it always works, so it makes more sense to me to only enable it by default when we know it's necessary by default; hence checking the kernel version.
