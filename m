From: "naderhaj" <naderhaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] shogihome: fix darwin sandboxed build
Date: Fri, 20 Nov 2026 13:53:31 +0000
Message-ID: <590812.c7041274863@nixpkgs.nixlore.dev>
In-Reply-To: <590812@nixpkgs.nixlore.dev>
References: <590812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590812#issuecomment-7041274863
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Built on aarch64-darwin, the build itself works now, but the app crashes on launch:
> > ```
> >     $ open result/Applications/ShogiHome.app
> >     -> "ShogiHome quit unexpectedly"
> > ```
> 
> Please give it another try, I tested on my mac mini and it now launches correctly after adding re-signing to the build.

I gave it another try, It crashes:
```
Exception Type:    EXC_BAD_ACCESS (SIGKILL (Code Signature Invalid))
Termination Reason:  Namespace CODESIGNING, Code 2, Invalid Page

Thread 0 Crashed::  Dispatch queue: com.apple.main-thread
0   Electron Framework    electron::fuses::IsRunAsNodeEnabled() + 4
1   ShogiHome
2   dyld                  start + 6992
...
```
