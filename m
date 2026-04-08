From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bootstrap GHC from source
Date: Wed, 08 Apr 2026 16:19:32 +0000
Message-ID: <503150.c4207766592@nixpkgs.nixlore.dev>
In-Reply-To: <503150@nixpkgs.nixlore.dev>
References: <503150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/503150#issuecomment-4207766592
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hugs builds and works on riscv64, so it would make for a portable starting point no matter the path taken.

```
[nixos@nixos:~/system]$ uname -a
Linux nixos 6.19.8 #1-NixOS SMP PREEMPT Fri Mar 13 16:26:05 UTC 2026 riscv64 GNU/Linux

[nixos@nixos:~/system]$ /nix/store/72b69mgcppcvycpn9max9084vywv5gi3-hugs98-2006-09/bin/hugs
__   __ __  __  ____   ___      _________________________________________
||   || ||  || ||  || ||__      Hugs 98: Based on the Haskell 98 standard
||___|| ||__|| ||__||  __||     Copyright (c) 1994-2005
||---||         ___||           World Wide Web: http://haskell.org/hugs
||   ||                         Bugs: http://hackage.haskell.org/trac/hugs
||   || Version: September 2006 _________________________________________

Haskell 98 mode: Restart with command line option -98 to enable extensions

Type :? for help
Hugs> putStrLn "Hello, world!"
Hello, world!
```
