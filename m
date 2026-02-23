From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/network-interfaces: Add iplvan support
Date: Mon, 23 Feb 2026 18:37:44 +0000
Message-ID: <493244.c3946586683@nixpkgs.nixlore.dev>
In-Reply-To: <493244@nixpkgs.nixlore.dev>
References: <493244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493244#issuecomment-3946586683
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`systemd.network.networks.*.ipvlan` doesn't exist. I guess it wasn't mapped in NixOS.
You should check out the implementation of the systemd-networkd module and add it.
