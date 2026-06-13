From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stevenblack-blocklist: entry "fe80::1%lo0 localhost" crashes dnsmasq, breaking DHCP on libvirt networks
Date: Sat, 13 Jun 2026 06:53:47 +0000
Message-ID: <525573.c4697795670@nixpkgs.nixlore.dev>
In-Reply-To: <525573@nixpkgs.nixlore.dev>
References: <525573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/525573#issuecomment-4697795670
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just wanted to pop by and give an update to say that trying to patch out bad hostnames did not work for me. This might be because I use some of the extra blocklists added (specifically porn, gamblin, and socials). I found it a lot easier to simply disable the blocklist entirely for now, though I admit that sucks.
