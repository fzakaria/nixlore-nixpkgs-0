From: "Kitt3120" <Kitt3120@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: davinci-resolve: segfaulting
Date: Sun, 25 Jan 2026 23:12:08 +0000
Message-ID: <448456.c3797382568@nixpkgs.nixlore.dev>
In-Reply-To: <448456@nixpkgs.nixlore.dev>
References: <448456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/448456#issuecomment-3797382568
X-GitHub-Login: Kitt3120
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hey! Just a heads-up: with update [#481349](https://github.com/NixOS/nixpkgs/pull/481349), everything is working with my RX 9060 XT. I tested it using a custom build.nix for DaVinci Resolve Studio 20.2.3 (customized for my specific use case), but I also confirmed that the standard Nixpkgs 20.2.3 package works perfectly too!
> 
> Hope this helps. The two key steps that allowed me to launch it were unsetting Rusticl and specifying the LD_LIBRARY_PATH with a specific version of mesa

That's great news! Thanks for sharing. A bit busy right now, but I will probably test this when the rocm update hits nixos-unstable.

Can you try if smooth cut works for you?
