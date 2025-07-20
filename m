From: "generic-internet-user" <generic-internet-user@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: bluetooth headphones do not play audio
Date: Sun, 20 Jul 2025 12:05:35 +0000
Message-ID: <426467.c3094477571@nixpkgs.nixlore.dev>
In-Reply-To: <426467@nixpkgs.nixlore.dev>
References: <426467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426467#issuecomment-3094477571
X-GitHub-Login: generic-internet-user
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a kernel regression apparently; the reason switching to an LTS kernel did not make it work was because those _probably_ (haven't verified and I am _not_ going to waste time building the kernel over this, but seems likely) got hit as well.

This might not belong here since it hit all distros shipping kernels that new (also got this on Fedora Rawhide KDE live iso with 6.16.0-rc6) but keeping it here anyway.

The bluez bump is suspicious too however, so not sure.
