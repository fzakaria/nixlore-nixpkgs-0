From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.bridges is broken
Date: Wed, 28 Jan 2026 11:14:57 +0000
Message-ID: <483785.c3810687147@nixpkgs.nixlore.dev>
In-Reply-To: <483785@nixpkgs.nixlore.dev>
References: <483785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/483785#issuecomment-3810687147
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After updating to the latest nixpgks-unstable (https://github.com/NixOS/nixpkgs/commit/c5296fdd05cfa2c187990dd909864da9658df755)

Updating from unstable? Do you know the version to help bisecting?

> and rebooting, the bridge stopped working: my desktop PC went offline.

Offline as in? Can you ping the machine? Try `ping ff02::1%br0`, maybe the link is working but DHCP or IP address aren't configured.

> I'm using iptables by the way. Maybe I should finally switch to nftables ?

It should have nothing to do with a bridge at that layer.
