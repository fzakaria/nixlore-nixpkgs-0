From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/iso-image: Implement the "Ventoy Compatible" protocol
Date: Fri, 26 Sep 2025 21:32:47 +0000
Message-ID: <435753.c3340580478@nixpkgs.nixlore.dev>
In-Reply-To: <435753@nixpkgs.nixlore.dev>
References: <435753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435753#issuecomment-3340580478
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with keeping this on the sidelines for now. There's a growing number of people who have [other concerns](https://github.com/NixOS/nixpkgs/issues/404663) with Ventoy, having official support would be both difficult and possibly controversial. There'd also need to be a strong incentive for a maintainer to keep this thing working reliably, otherwise I fear it would just end up as another small piece of abandonware that nobody knows how to fix.

From my own testing, I'm not seeing any issues booting up a NixOS ISO from Ventoy, with and without `boot.initrd.systemd.enable`. I've also previously installed my system a handful of times whilst using Ventoy (though I'm now unsure if I will keep using it). I think we should just leave it alone, if someone wants to use it that's great, but if they have issues, they should figure out an alternative, like directly burning the ISO to a USB.

> We've seen countless users struggle with NixOS because our ISOs are a little unreliable with Ventoy.

FWIW there's been a couple of other distros that have simply failed to boot properly with Ventoy without some hack or alternative measure. I don't know if they are still broken, but historically **Arch Linux** stopped booting with normal mode, **System Rescue** couldn't boot at all, and some versions of **Windows PE** had issues with reliable startup.
