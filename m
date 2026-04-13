From: "OFFTKP" <OFFTKP@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] felix86: init at 26.04
Date: Mon, 13 Apr 2026 11:15:55 +0000
Message-ID: <499514.c4235954547@nixpkgs.nixlore.dev>
In-Reply-To: <499514@nixpkgs.nixlore.dev>
References: <499514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499514#issuecomment-4235954547
X-GitHub-Login: OFFTKP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > One thing I notice about the test results is that all the 32-bit ones fail
> 
> Indeed, and it's because `libc6:i386` is missing from the rootfs:

Ah I see, I think you probably downloaded the ["Tiny" rootfs](https://github.com/felix86-emu/rootfs/blob/513648ad94330f4ab9a7b245c58d924cd2a8183a/Tiny/Tiny.sh) which only has the 64-bit libraries.
