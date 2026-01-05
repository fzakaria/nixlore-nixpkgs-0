From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: enable by default
Date: Mon, 05 Jan 2026 16:17:31 +0000
Message-ID: <477049.c3711132368@nixpkgs.nixlore.dev>
In-Reply-To: <477049@nixpkgs.nixlore.dev>
References: <477049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477049#issuecomment-3711132368
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't this break a lot of stuff? Does it enable `iptables-nft` for backward compatibility?

I have just manually tested `virt-manager` which reportedly relies on `iptables`, and it works just fine. I'm unsure of what pulls in `iptables-nft` if anything.

Anything that relies on the kernel module `ip_tables` seems to be broken anyways as seen with `pkgs.waydroid`.
