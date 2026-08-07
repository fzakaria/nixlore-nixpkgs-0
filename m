From: "VZstless" <VZstless@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfetch: 0-unstable-2024-02-02 -> 0-unstable-2024-12-15
Date: Fri, 07 Aug 2026 03:04:23 +0000
Message-ID: <549380.c5211706802@nixpkgs.nixlore.dev>
In-Reply-To: <549380@nixpkgs.nixlore.dev>
References: <549380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549380#issuecomment-5211706802
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Modifying rec to finalAttrs in the script, as well as wrapProgram to runHook
> 
> there seems to be no hook that wraps the executable to have bash and wget in it's path though. after building the package, i just get the original script with the shebang patched at most.

So you want the original wrapper like before this modification instead of runHook, right? :thinking:
