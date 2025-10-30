From: "dvaerum" <dvaerum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptcpdump: init at 0.36.0
Date: Thu, 30 Oct 2025 02:28:56 +0000
Message-ID: <454547.c3465884823@nixpkgs.nixlore.dev>
In-Reply-To: <454547@nixpkgs.nixlore.dev>
References: <454547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454547#issuecomment-3465884823
X-GitHub-Login: dvaerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@neilmayhew 

> I started out trying to do what this derivation does but gave up because it was getting complicated and I'm not a Go programmer

I am also not a go programmer or expert; I was mostly just trying my way through it with different ways to make it work because I was not sure what the right way to do it was, which is why I made the build options.

Looking back at it, the compiling of the eBPF code should probably have been done in a separate derivation altogether, and the static building, as you point out, doesn't really matter, because it is all rebuilt again anyway when something moves or a lib is updated. I think I ended up with too much tunnel vision on this.

> However, I haven't tested the output of my derivation at all thoroughly, and I'd be glad if you could try it out @dvaerum since you have real use cases for it.

I will try it out when I have the time, but the next 7 days are a bit busy
