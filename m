From: "hustlerone" <hustlerone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] grub2: 2.12 -> 2.14
Date: Sun, 18 Jan 2026 15:09:06 +0000
Message-ID: <481112.c3765391353@nixpkgs.nixlore.dev>
In-Reply-To: <481112@nixpkgs.nixlore.dev>
References: <481112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481112#issuecomment-3765391353
X-GitHub-Login: hustlerone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Since GRUB releng has historically been pretty bad/regression‐filled, and this is the first release in a few years, we should be conservative with testing before merging this, especially as we move towards not using GRUB on the ISO and for any new installs and maintaining it for compatibility.
> 
> Indeed, I want this to be thoroughly tested.
> 
> It seems to work just fine as a coreboot payload on my distro, although I don't know why some modules are not built anymore.

Namely, `gfxterm_menu`.

On my coreboot distro i pull in this PR for grub, and I have added in some patches for xhci support and nvme, they also don't seem to be built for some reason. I am not sure why
