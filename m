From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-networkd: align config with upstream
Date: Sat, 04 Apr 2026 00:38:42 +0000
Message-ID: <499872.c4185843151@nixpkgs.nixlore.dev>
In-Reply-To: <499872@nixpkgs.nixlore.dev>
References: <499872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499872#issuecomment-4185843151
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The documentation is out of sync with the code:
> 
> On https://www.freedesktop.org/software/systemd/man/latest/systemd.network.html, there is no `RouteMetric` directive under `[DHCPv6]` section, however on `v259` tag, `grep DHCPv6\\. src/network/networkd-network-gperf.gperf` shows `DHCPv6.RouteMetric` as an option.

Huh this option is deprecated thus not documented, no issues then.
