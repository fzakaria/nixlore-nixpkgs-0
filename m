From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reaper, libswell: fix directory opening
Date: Mon, 24 Nov 2025 04:04:47 +0000
Message-ID: <464248.c3568852041@nixpkgs.nixlore.dev>
In-Reply-To: <464248@nixpkgs.nixlore.dev>
References: <464248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464248#issuecomment-3568852041
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Looks like we're also missing PRELOAD_GDK=1 in the make flags
> 
> Do you know what it does in practice? I've looked at the makefile and it also builds/works fine without it. Can't tell a difference from the normal bundle.
> 
> Unless you'd rather go the described way regardless.

The makefile is a little hard to read, but it seems like it changes how gtk is linked, I tend to go with setting it just because that's what was recommended to us. I'd just be worried that it'd have weird issues that we might not catch immediately otherwise.

> Just waiting a moment with the patch - I got a response that it may be included upstream. Giving it until the end of the week :)

at last!! haha. waiting a week is fine by me.
