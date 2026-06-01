From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnu-efi: 4.0.2 -> 4.0.4
Date: Mon, 01 Jun 2026 00:27:32 +0000
Message-ID: <467914.c4588700638@nixpkgs.nixlore.dev>
In-Reply-To: <467914@nixpkgs.nixlore.dev>
References: <467914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467914#issuecomment-4588700638
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Regression in [ncroxon/gnu-efi#77](https://github.com/ncroxon/gnu-efi/pull/77).

This was fixed in the latest release.

@magneticflux- Any idea how to fix syslinux? I tried applying some other Arch patches but that didn't help.
```
/nix/store/s2946bl9ciwzhafd66jhansrmxq9xhqm-binutils-2.46/bin/ld.bfd: /build/source/efi64/efi/../core/elflink/load_env32.o: in function `start_ldlinux':
/build/source/core/elflink/load_env32.c:131:(.text+0xe2): undefined reference to `longjmp'
/nix/store/s2946bl9ciwzhafd66jhansrmxq9xhqm-binutils-2.46/bin/ld.bfd: /build/source/core/elflink/load_env32.c:133:(.text+0xee): undefined reference to `setjmp'
/nix/store/s2946bl9ciwzhafd66jhansrmxq9xhqm-binutils-2.46/bin/ld.bfd: /build/source/efi64/com32/lib/exit.o: in function `_exit':
/build/source/com32/lib/exit.c:57:(.text+0x1b): undefined reference to `longjmp'
/nix/store/s2946bl9ciwzhafd66jhansrmxq9xhqm-binutils-2.46/bin/ld.bfd: /build/source/efi64/com32/lib/sys/module/exec.o: in function `spawn_load':
/build/source/com32/lib/sys/module/exec.c:206:(.text+0x198): undefined reference to `setjmp'
```
