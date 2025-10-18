From: "lucyferu" <lucyferu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: stremio
Date: Sat, 18 Oct 2025 13:22:16 +0000
Message-ID: <437992.c3418426977@nixpkgs.nixlore.dev>
In-Reply-To: <437992@nixpkgs.nixlore.dev>
References: <437992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437992#issuecomment-3418426977
X-GitHub-Login: lucyferu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > When I do that, my laptop fan start spinning like crazy, the rebuild slows down to the point of getting stuck and all I can do is Ctrl+C everything and redo a build without Stremio (and qtwebengine).
> 
> [@lucyferu](https://github.com/lucyferu) It did so for me too, and my solution was to use stremio from an older nixpkgs revision where it _is_ being built:
> 
> https://github.com/rotmh/conf/blob/680665ca7453c89f042a2b210d70257b2ecb2f87/flake.nix#L7-L12 https://github.com/rotmh/conf/blob/680665ca7453c89f042a2b210d70257b2ecb2f87/users/rotmh/home/default.nix#L26-L32
> 
> note: no need to permit `qtwebengine-5.15.19` when using the above method.

It worked for me. Thank you very much for sharing your settings.
