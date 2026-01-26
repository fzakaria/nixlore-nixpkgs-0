From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.bridges is broken
Date: Mon, 26 Jan 2026 22:55:10 +0000
Message-ID: <483785.c3802149828@nixpkgs.nixlore.dev>
In-Reply-To: <483785@nixpkgs.nixlore.dev>
References: <483785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483785#issuecomment-3802149828
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm using `iptables` by the way. Maybe I should finally switch to `nftables` ?

The problem is solved until the next reboot, by running `sudo ip link set enp196s0 master br0` (my interfaces are `enp196s0` and `enp197s0`)
