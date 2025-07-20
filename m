From: "generic-internet-user" <generic-internet-user@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: bluetooth headphones do not play audio
Date: Sun, 20 Jul 2025 13:28:54 +0000
Message-ID: <426467.c3094520575@nixpkgs.nixlore.dev>
In-Reply-To: <426467@nixpkgs.nixlore.dev>
References: <426467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426467#issuecomment-3094520575
X-GitHub-Login: generic-internet-user
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just found this: https://gitlab.archlinux.org/archlinux/packaging/packages/linux/-/issues/149

So it looks like there's patches already for it... the issue description is _slightly_ different (disconnect after audio appears on sink; mine is just silent failure) but that's with different headphones and some people just didn't experience this at all so I guess it's device-specific like _everything_ Linux BT is.

Am currently trying to get pipewire going to verify that, also will get rid of the volume script just in case (as if it should affect anything, but you never know)
