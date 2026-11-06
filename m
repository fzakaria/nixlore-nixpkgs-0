From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 262.1 -> 262.2
Date: Fri, 06 Nov 2026 23:45:10 +0000
Message-ID: <584077.c6698862127@nixpkgs.nixlore.dev>
In-Reply-To: <584077@nixpkgs.nixlore.dev>
References: <584077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584077#issuecomment-6698862127
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran the networkd NixOS test coverage against with 262.2, and all the networkd tests in `systemd.nixosTests` pass.
- `systemd-networkd{,-bridge,-dhcpserver,-dhcpserver-static-leases,-vrf}`
- `systemd-initrd-networkd-*`
- `initrd-network-openvpn`
- `systemd-resolved`
- `systemd-timesyncd*`
- `predictable-interface-names.*`
- `ipv6`
- `corerad`
- `hostname`
