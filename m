From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libc: fix build
Date: Sat, 19 Sep 2026 17:36:21 +0000
Message-ID: <564733.c5743976140@nixpkgs.nixlore.dev>
In-Reply-To: <564733@nixpkgs.nixlore.dev>
References: <564733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564733#issuecomment-5743976140
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That failure is a bunch of this:
>
> ```
> /build/libc-src-21.1.8/libc/src/__support/OSUtil/linux/io.h:16:10: fatal error: 'sys/syscall.h' file not found
>    16 | #include <sys/syscall.h> // For syscall numbers.
>       |          ^~~~~~~~~~~~~~~
> 1 error generated.
> ```
Unfortunately I don't have an `aarch64` system to debug / test, my Raspberry Pi has recently already melted down twice while trying to test large rebuilds.
