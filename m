From: "sini" <sini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nvidia-persistenced
Date: Mon, 08 Sep 2025 18:57:15 +0000
Message-ID: <437066.c3267529553@nixpkgs.nixlore.dev>
In-Reply-To: <437066@nixpkgs.nixlore.dev>
References: <437066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437066#issuecomment-3267529553
X-GitHub-Login: sini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm still getting the same build failure when setting the nvidia package like this:
> 
> could it be due to `open = true;`?

No, it still fails with open = false. I've confirmed that it doesn't happen when I switch to the default kernel -- it's still happening when I use `boot.kernelPackages = pkgs.linuxPackages_cachyos` from `chaotic-cx/nyx`. I've opened an issue there to track.
