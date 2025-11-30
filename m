From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/waydroid: waydroid fails to start on latest nixpkgs unstable
Date: Sun, 30 Nov 2025 15:39:19 +0000
Message-ID: <459520.c3592709411@nixpkgs.nixlore.dev>
In-Reply-To: <459520@nixpkgs.nixlore.dev>
References: <459520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459520#issuecomment-3592709411
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

waydroid-nftables doesn't work for me if nftables is not enabled. I thought an assert is needed. And it doesn't work for me even if nftables is enabled. I get this error:

```
dnsmasq: failed to create listening socket for 192.168.240.1: Address already in use
```
