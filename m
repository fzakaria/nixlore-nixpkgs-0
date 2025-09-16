From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networking.firewall: trustedInterfaces not fully working with filterForward and checkReversePath
Date: Tue, 16 Sep 2025 10:43:37 +0000
Message-ID: <437920.c3297658560@nixpkgs.nixlore.dev>
In-Reply-To: <437920@nixpkgs.nixlore.dev>
References: <437920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437920#issuecomment-3297658560
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The trusted interface must be added so that DNS and DHCP can work

yeah, this was spotted a while ago in https://github.com/NixOS/nixpkgs/issues/425874
around that time something changed in nixos-unstable channel
I  noticed `libvirt now supports using nftables backend.` in [diff](https://github.com/NixOS/nixpkgs/compare/nixos-unstable@%7B2025-07-08%7D...nixos-unstable@%7B2025-07-16%7D.diff) 
related PR https://github.com/NixOS/nixpkgs/pull/424422
virbr0 problem was fixed in https://github.com/NixOS/nixpkgs/pull/432610
