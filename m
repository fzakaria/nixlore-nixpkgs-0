From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages.libc: fix build
Date: Sat, 19 Sep 2026 01:05:08 +0000
Message-ID: <564733.c5738097051@nixpkgs.nixlore.dev>
In-Reply-To: <564733@nixpkgs.nixlore.dev>
References: <564733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564733#issuecomment-5738097051
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That failure is a bunch of this:
```
/build/libc-src-21.1.8/libc/src/__support/OSUtil/linux/io.h:16:10: fatal error: 'sys/syscall.h' file not found
   16 | #include <sys/syscall.h> // For syscall numbers.
      |          ^~~~~~~~~~~~~~~
1 error generated.
```
