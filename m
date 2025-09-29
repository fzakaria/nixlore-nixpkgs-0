From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: canon-cups-ufr2: error when processing prints
Date: Mon, 29 Sep 2025 14:39:47 +0000
Message-ID: <440634.c3347376361@nixpkgs.nixlore.dev>
In-Reply-To: <440634@nixpkgs.nixlore.dev>
References: <440634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/440634#issuecomment-3347376361
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem, and have had for awhile now.  I'm using the AirPrint protocol, rather than the UFS2 protocol, as a workaround. (imageClass MF743Cdw over the network), because I've been too busy to invest the time (with "too busy" spanning the last six months, but I'm not sure when it stopped working)

I submitted a fix for an earlier version of this driver, but it has been clear that Canon software developers have been making changes to the software such that it's been tough to keep up with them in the Nixos system.

I will try to bisect the driver to see where it stopped working.
