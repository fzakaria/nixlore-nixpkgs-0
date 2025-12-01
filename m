From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/waydroid: waydroid fails to start on latest nixpkgs unstable
Date: Mon, 01 Dec 2025 18:27:23 +0000
Message-ID: <459520.c3598200462@nixpkgs.nixlore.dev>
In-Reply-To: <459520@nixpkgs.nixlore.dev>
References: <459520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459520#issuecomment-3598200462
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> waydroid-nftables doesn't work for me if nftables is not enabled.

What sort of error do you get if nftables is not enabled? I have tested my pull request on nixos-unstable, and do not have the option set, and it does work for me.

> And it doesn't work for me even if nftables is enabled. I get this error:
> ```
> dnsmasq: failed to create listening socket for 192.168.240.1: Address already in use
> ```

This seems like an unrelated issue. Have you tried rebooting after any changes?
