From: "Kitt3120" <Kitt3120@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: segfaulting
Date: Wed, 28 Jan 2026 20:33:50 +0000
Message-ID: <448456.c3813801409@nixpkgs.nixlore.dev>
In-Reply-To: <448456@nixpkgs.nixlore.dev>
References: <448456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448456#issuecomment-3813801409
X-GitHub-Login: Kitt3120
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Okay so here we go. This is far from perfect, and I had to copy over more than I wanted to from the original pkg declaration. At this point, this is not even a wrapper anymore, but almost its entirely own pkg declaration. But it freaking works. NixOS is awesome.
> 
> The problems are that the original davinci-studio pkg does not expose targetPkgs and extraInstallCommands. Also, no matter what package is used, when using the exposed extraPreBwrapCmds and extraBwrapArgs from original, they act like studio-variant is false. So I just inlined everything for now. Someone with more experience may feel free to improve this.

https://github.com/NixOS/nixpkgs/issues/448456#issuecomment-3453859659

Can confirm that DaVinci is also working with AMD's ROCm OpenCL implementation again. I am still using the same config as I have written in my quoted comment, pinned to old mesa. Smooth cut also works now. Everything seems fixed by what I can tell from quick testing.

Edit:

Now using the davinci-resolve-studio from nixpkgs without any modifications. No more pinning a mesa version for it, no more overriding the pkg. It just works out of the box for AMD ROCm again. I think we can wait for some more people to confirm (maybe also have a look at the AUR and CachyOS forum), and close this when confirmed.
