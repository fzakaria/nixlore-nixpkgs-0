From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: Add iplvan support
Date: Mon, 23 Feb 2026 18:50:56 +0000
Message-ID: <493244.c3946646213@nixpkgs.nixlore.dev>
In-Reply-To: <493244@nixpkgs.nixlore.dev>
References: <493244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493244#issuecomment-3946646213
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `systemd.network.networks.*.ipvlan` doesn't exist. I guess it wasn't mapped in NixOS. You should check out the implementation of the systemd-networkd module and add it.

`systemd.network.netdevs.<name>.ipvlanConfig` did already exist. So i added the missing entry `systemd.network.networks.*.ipvlan`
