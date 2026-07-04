From: "dshatz" <dshatz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-cli: init at 0.11.1
Date: Sat, 04 Jul 2026 10:22:56 +0000
Message-ID: <535157.c4881603596@nixpkgs.nixlore.dev>
In-Reply-To: <535157@nixpkgs.nixlore.dev>
References: <535157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535157#issuecomment-4881603596
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Hi @dshatz,
> > > I know this was already merged a few days ago, but would it make sense to rename it to `kotlin-toolchain` in future releases to stay closer to the project name? For me `kotlin-cli` just isn't what I would expect this to be called in nixpkgs. Nevertheless it's great to see that it's now in nixpkgs, thanks!
> > 
> > 
> > Yes, I can agree with this!
> 
> Great!
> 
> I thought about it a bit more about it since I commented, and I think both names can make sense. Is the goal to package just the `kotlin` toolchain CLI, or the whole Kotlin toolchain project (for now just the CLI)? From [their blog post](https://blog.jetbrains.com/amper/2026/06/kotlin-toolchain-0-11/#amper-is-now-the-kotlin-toolchain) it seems that it's intended to stay as a single binary (`kotlin`), even though the rebranding from Amper to toolchain sounds much broader.
> 
> It's a bit pedantic, and I don't think it matters a whole lot though, searching for "Kotlin Toolchain" in nixpkgs it should still be easy to find either way, and it would only really matter if the project scope changes over time.

Perhaps we can come back to this question when the project matures a little bit.
