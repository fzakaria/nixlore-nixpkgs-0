From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.systems: warn on usage of mingw aliases
Date: Sun, 08 Nov 2026 15:57:58 +0000
Message-ID: <506402.c6723681495@nixpkgs.nixlore.dev>
In-Reply-To: <506402@nixpkgs.nixlore.dev>
References: <506402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506402#issuecomment-6723681495
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Not sure how to fix the CI errors. Marking this as ready for review
> 
> You should replace all usages to newer attributes, eg here
> 
> https://github.com/NixOS/nixpkgs/blob/68d5d77fffc1c9c6bde7ad7356dae82e6e4041d2/pkgs/applications/emulators/wine/packages.nix#L62
> 
> ```
>    > evaluation warning: mingwW64 has been replaced by mingw-msvcrt-x86_64
>    > evaluation warning: mingwW64 has been replaced by mingw-msvcrt-x86_64
>    > evaluation warning: mingw32 has been replaced by mingw-msvcrt-i686
>    > evaluation warning: mingw32 has been replaced by mingw-msvcrt-i686
> ```

Oh, I forgot there's usages of this. Yeah, I should probably fix that. 😆
