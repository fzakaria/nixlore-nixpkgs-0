From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: add riscv64-linux support
Date: Sun, 12 Jul 2026 18:41:56 +0000
Message-ID: <533574.c4952323111@nixpkgs.nixlore.dev>
In-Reply-To: <533574@nixpkgs.nixlore.dev>
References: <533574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533574#issuecomment-4952323111
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If that ok for you i think that would be great to backport that in 26.05 for unlock deno on stable release.
> 
> In principle that is appreciated, as you add something new instead of changing something existing. Because you had to touch the rusty-v8 build recipe for the src-bindings stuff, it triggers a rebuild of deno and its dependencies on all supported systems. However, this change cannot really break anything existing from the look of it. However, what is the use of the backport? I'd guess that you run machines on riscv with nixos-unstable anyways? But if it helps you, we can backport it IMO.
> 
> Maybe we can combine it with another PR I have in the works to limit the amount of hydra rebuilds.

Hi,

Actually, I'm trying to make both the unstable and stable versions reliable. On top of that, my builders are on 26.05, but I build against unstable or stable depending on what's needed.
So if a backport is possible, I'd appreciate it otherwise, no worries.

Best Regards
