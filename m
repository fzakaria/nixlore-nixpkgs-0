From: "OFFTKP" <OFFTKP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] felix86: init at 26.04
Date: Thu, 16 Apr 2026 20:04:20 +0000
Message-ID: <499514.c4263043797@nixpkgs.nixlore.dev>
In-Reply-To: <499514@nixpkgs.nixlore.dev>
References: <499514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499514#issuecomment-4263043797
X-GitHub-Login: OFFTKP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > > One thing I notice about the test results is that all the 32-bit ones fail
> > > 
> > > 
> > > Indeed, and it's because `libc6:i386` is missing from the rootfs:
> > 
> > 
> > Ah I see, I think you probably downloaded the ["Tiny" rootfs](https://github.com/felix86-emu/rootfs/blob/513648ad94330f4ab9a7b245c58d924cd2a8183a/Tiny/Tiny.sh) which only has the 64-bit libraries.
> 
> At the time where I originally ran the tests, yes. But here I tried building [the Ubuntu image](https://github.com/felix86-emu/rootfs/blob/513648ad94330f4ab9a7b245c58d924cd2a8183a/Ubuntu-24.04/Ubuntu.sh) locally, and it didn't have that library. I guess I may be doing something wrong when generating it because the one from [the CDN](https://cdn.felix86.com/rootfs/Ubuntu-24.04.tar.gz) works fine.
> 
> **PS:** I'm also getting different sizes. The CDN rootfs tarball is ~1GB while the generated one is ~150MB.

Ah... I think that was something I noticed in the past. It was something about my image not being extracted correctly. I'll look into fixing the docker script.
