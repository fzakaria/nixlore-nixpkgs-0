From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] d2: fix inability to output images
Date: Wed, 29 Apr 2026 22:34:50 +0000
Message-ID: <488723.c4348019500@nixpkgs.nixlore.dev>
In-Reply-To: <488723@nixpkgs.nixlore.dev>
References: <488723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488723#issuecomment-4348019500
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think this broke d2 on darwin?
> 
> ```
>        error: Refusing to evaluate package 'libdrm-2.4.131' in /nix/store/l61vfkyy0qrnz9bmgx84fa7z3bjzhyp4-source/pkgs/by-name/li/libdrm/package.nix:69 because it is not available on the requested hostPlatform:
>          hostPlatform.system = "aarch64-darwin"
>          package.meta.platforms = [
>            "i686-cygwin"
>            "x86_64-cygwin"
>            "i686-freebsd"
>            "x86_64-freebsd"
>            "aarch64-freebsd"
>            "x86_64-solaris"
>            "aarch64-linux"
>            "arc-linux"
>            "armv5tel-linux"
>            "armv6l-linux"
>            "armv7a-linux"
>            "armv7l-linux"
>            "i686-linux"
>            "loongarch64-linux"
>            "m68k-linux"
>            "sh4-linux"
>            "microblaze-linux"
>            "microblazeel-linux"
>            "mips-linux"
>            "mips64-linux"
>            "mips64el-linux"
>            "mipsel-linux"
>            "powerpc-linux"
>            "powerpc64-linux"
>            "powerpc64le-linux"
>            "riscv32-linux"
>            "riscv64-linux"
>            "s390-linux"
>            "s390x-linux"
>            "x86_64-linux"
>            "aarch64-netbsd"
>            "armv6l-netbsd"
>            "armv7a-netbsd"
>            "armv7l-netbsd"
>            "i686-netbsd"
>            "m68k-netbsd"
>            "mipsel-netbsd"
>            "powerpc-netbsd"
>            "riscv32-netbsd"
>            "riscv64-netbsd"
>            "x86_64-netbsd"
>            "i686-openbsd"
>            "x86_64-openbsd"
>            "x86_64-redox"
>          ]
> ```

I can't see how as all the packages added cross compile to aarch64-darwin.

Ill take a look though
