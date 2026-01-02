From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5_5: init at 5.5.0
Date: Fri, 02 Jan 2026 19:26:56 +0000
Message-ID: <473564.c3706079840@nixpkgs.nixlore.dev>
In-Reply-To: <473564@nixpkgs.nixlore.dev>
References: <473564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473564#issuecomment-3706079840
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Build on aarch64-darwin seems to be failing:
> 
> ```
>        > Undefined symbols for architecture arm64:
>        >   "_luaG_getfuncline", referenced from:
>        >       _PrintFunction in luac.o
>        >   "_luaU_dump", referenced from:
>        >       _pmain in luac.o
>        > ld: symbol(s) not found for architecture arm64
>        > clang: error: linker command failed with exit code 1 (use -v to see invocation)
>        > make[2]: *** [Makefile:69: luac] Error 1
>        > make[2]: Leaving directory '/nix/var/nix/builds/nix-79414-586306885/lua-5.5.0/src'
>        > make[1]: *** [Makefile:129: macosx] Error 2
>        > make[1]: Leaving directory '/nix/var/nix/builds/nix-79414-586306885/lua-5.5.0/src'
>        > make: *** [Makefile:55: macosx] Error 2
> ```

Fixed. Patch needed to be re-created for the Lua 5.5 source.
