From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd-dispatcher: add warning when useNetworkd is not enabled
Date: Mon, 13 Jul 2026 15:51:02 +0000
Message-ID: <540080.c4959854676@nixpkgs.nixlore.dev>
In-Reply-To: <540080@nixpkgs.nixlore.dev>
References: <540080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540080#issuecomment-4959854676
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thats right, probably we want to check for [systemd](https://search.nixos.org/options?channel=26.05&query=systemd).[network](https://search.nixos.org/options?channel=26.05&query=systemd.network).[enable](https://search.nixos.org/options?channel=26.05&query=systemd.network.enable)?
@jackhenry can you open an other PR?
