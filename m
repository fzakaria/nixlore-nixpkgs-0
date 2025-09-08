From: "alexandre-hallaine" <alexandre-hallaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscale: Build failure with portlist tests on NixOS 25.05 - "seek /proc/net/tcp: illegal seek"
Date: Mon, 08 Sep 2025 13:42:51 +0000
Message-ID: <438765.c3266403524@nixpkgs.nixlore.dev>
In-Reply-To: <438765@nixpkgs.nixlore.dev>
References: <438765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438765#issuecomment-3266403524
X-GitHub-Login: alexandre-hallaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I feel like it might still be worth considering disabling the tests, perhaps only once a fixed kernel is available in nixpkgs. Otherwise, there is no way to fix an affected system without going through a dance of manually changing the configuration, updating, rebooting, changing the config again, and updating again, from what I understand. Any auto-updating machine with Tailscale will stop updating forever. And if you are reliant on Tailscale for connecting to the machine, I think your only choice is temporarily disabling the tests anyway. The alternative of having some (minor?) Tailscale functionality broken until the next reboot is of course not ideal either, but seems preferable to me.

I think only the test that failed.

https://github.com/tailscale/tailscale/issues/16966#issuecomment-3239543750
