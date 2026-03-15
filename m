From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/networking: Wake on WLAN requires manual enabling after every boot
Date: Sun, 15 Mar 2026 19:16:49 +0000
Message-ID: <500173.c4063709991@nixpkgs.nixlore.dev>
In-Reply-To: <500173@nixpkgs.nixlore.dev>
References: <500173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500173#issuecomment-4063709991
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could try to implement this as part of the system activation logic, but I'm not sure it's a good idea to bring interfaces down and hoping they come back up: there's a good chance of locking yourself out of a remote machine.

There must be some way to do this during system activation without bringing the interfaces down. Firstly because this already works as advertised for Ethernet interfaces, and secondly because nobody would bother with WoWLAN if they had to do this manually on every boot.
