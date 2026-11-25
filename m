From: "alfarelcynthesis" <alfarelcynthesis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauon: 13.0.0 -> 14.0.0
Date: Wed, 25 Nov 2026 14:52:13 +0000
Message-ID: <586727.c7165942770@nixpkgs.nixlore.dev>
In-Reply-To: <586727@nixpkgs.nixlore.dev>
References: <586727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586727#issuecomment-7165942770
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Looks mostly fine, but I would like to clarify what role zeroconf is playing here. What purpose does adding it serve? Was it tested manually at all?
> > Side note
> 
> Hi, @alfarelcynthesis
> 
> Thanks for the review.
> 
>     * zeroconf is declared in upstream's project.toml. It wasn't listed in this nix file bcos it was pulled via pychromecast, I think it's better to declare explicitly to align with upstream.
> 
>     * I verified both 13.1.1 and 14.0.0 on x86 linux desktop (Wayland, Noctalia)

Looking closer, seems like zeroconf support was added a while ago, that much should be fine.
I'll retest this for 14.0.0 and then approve, thank you for your patience!
