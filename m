From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: enable by default
Date: Mon, 05 Jan 2026 16:37:00 +0000
Message-ID: <477049.c3711206723@nixpkgs.nixlore.dev>
In-Reply-To: <477049@nixpkgs.nixlore.dev>
References: <477049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477049#issuecomment-3711206723
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I have just manually tested virt-manager which reportedly relies on iptables, and it works just fine.
> 
> Do you mean libvirtd? I would think that libvirtd depends on iptables, not virt-manager.

I tested `virt-manager` since I personally use it, and it relies on `libvirtd` for at least qemu from my understanding.
