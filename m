From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/waydroid: waydroid fails to start on latest nixpkgs unstable
Date: Tue, 02 Dec 2025 08:22:50 +0000
Message-ID: <459520.c3600799469@nixpkgs.nixlore.dev>
In-Reply-To: <459520@nixpkgs.nixlore.dev>
References: <459520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459520#issuecomment-3600799469
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disbled nft and reboot. I can't reproduce the nft problem anymore. But the dnsmasq problem persists. Looks like it's not related to the nameserver setting. I disabled the setting and still saw this problem.

I also tested old kernel with iptables and I can still see the dnsmasq problem so I thought it's not caused by nft anyway.
