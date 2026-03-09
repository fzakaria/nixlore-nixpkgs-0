From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pony-corral: Tells hydra to use base arch instead of native
Date: Mon, 09 Mar 2026 07:52:02 +0000
Message-ID: <493128.c4021828600@nixpkgs.nixlore.dev>
In-Reply-To: <493128@nixpkgs.nixlore.dev>
References: <493128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493128#issuecomment-4021828600
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Writing build/release/corral.o
'armv8-a' is not a recognized processor for this target (ignoring processor)
'armv8-a' is not a recognized processor for this target (ignoring processor)
'armv8-a' is not a recognized processor for this target (ignoring processor)
'armv8-a' is not a recognized processor for this target (ignoring processor)
Linking build/release/corral
/nix/store/qqziv5d3n38l3kvcr3k3q7h29dlh540g-binutils-2.44/bin/ld: build/release/corral.o: in function `files_File_box__final_o':
corral:(.text+0x71684): undefined reference to `__floatdidf'
/nix/store/qqziv5d3n38l3kvcr3k3q7h29dlh540g-binutils-2.44/bin/ld: corral:(.text+0x71768): undefined reference to `__floatdidf'
/nix/store/qqziv5d3n38l3kvcr3k3q7h29dlh540g-binutils-2.44/bin/ld: corral:(.text+0x71774): undefined reference to `__floatdidf'
/nix/store/qqziv5d3n38l3kvcr3k3q7h29dlh540g-binutils-2.44/bin/ld: corral:(.text+0x71780): undefined reference to `__floatunsidf'
/nix/store/qqziv5d3n38l3kvcr3k3q7h29dlh540g-binutils-2.44/bin/ld: corral:(.text+0x71798): undefined reference to `__divdf3'
/nix/store/qqziv5d3n38l3kvcr3k3q7h29dlh540g-binutils-2.44/bin/ld: corral:(.text+0x717a0): undefined reference to `__adddf3'
/nix/store/qqziv5d3n38l3kvcr3k3q7h29dlh540g-binutils-2.44/bin/ld: corral:(.text+0x717bc): undefined reference to `__muldf3'
/nix/store/qqziv5d3n38l3kvcr3k3q7h29dlh540g-binutils-2.44/bin/ld: build/release/corral.o: in function `I64_Deserialise':
corral:(.text+0x83208): undefined reference to `__floatdidf'
/nix/store/qqziv5d3n38l3kvcr3k3q7h29dlh540g-binutils-2.44/bin/ld: corral:(.text+0x8321c): undefined reference to `__floatdidf'
/nix/store/qqziv5d3n38l3kvcr3k3q7h29dlh540g-binutils-2.44/bin/ld: build/release/corral.o: in function `U8_Deserialise':
corral:(.text+0x853b0): undefined reference to `__floatunsidf'
/nix/store/qqziv5d3n38l3kvcr3k3q7h29dlh540g-binutils-2.44/bin/ld: corral:(.text+0x853c4): undefined reference to `__floatunsidf'
/nix/store/qqziv5d3n38l3kvcr3k3q7h29dlh540g-binutils-2.44/bin/ld: build/release/corral.o: in function `F64_Deserialise':
corral:(.text+0x86a88): undefined reference to `__adddf3'
/nix/store/qqziv5d3n38l3kvcr3k3q7h29dlh540g-binutils-2.44/bin/ld: corral:(.text+0x86a9c): undefined reference to `__adddf3'
/nix/store/qqziv5d3n38l3kvcr3k3q7h29dlh540g-binutils-2.44/bin/ld: corral:(.text+0x86ab0): undefined reference to `__muldf3'
/nix/store/qqziv5d3n38l3kvcr3k3q7h29dlh540g-binutils-2.44/bin/ld: corral:(.text+0x86ac4): undefined reference to `__muldf3'
/nix/store/qqziv5d3n38l3kvcr3k3q7h29dlh540g-binutils-2.44/bin/ld: corral:(.text+0x86b00): undefined reference to `__divdf3'
/nix/store/qqziv5d3n38l3kvcr3k3q7h29dlh540g-binutils-2.44/bin/ld: corral:(.text+0x86b14): undefined reference to `__divdf3'
collect2: error: ld returned 1 exit status
Error:
unable to link: gcc -o build/release/corral -O3 -march=armv8-a    build/release/corral.o  -Wl,--exclude-libs,libgcc.a -Wl,--exclude-libs,libgcc_real.a -Wl,--exclude-libs,libgnustl_shared.so -Wl,--exclude-libs,libunwind.a -lpthread -L"/nix/store/45bha8hap251kx9ax05m8nb70s11xm9d-ponyc-0.60.6/lib/pony/0.60.6/bin/" -Wl,-rpath,"/nix/store/45bha8hap251kx9ax05m8nb70s11xm9d-ponyc-0.60.6/lib/pony/0.60.6/bin/" -L"/nix/store/45bha8hap251kx9ax05m8nb70s11xm9d-ponyc-0.60.6/lib/pony/0.60.6/bin/../lib/armv8-a" -Wl,-rpath,"/nix/store/45bha8hap251kx9ax05m8nb70s11xm9d-ponyc-0.60.6/lib/pony/0.60.6/bin/../lib/armv8-a" -L"/nix/store/45bha8hap251kx9ax05m8nb70s11xm9d-ponyc-0.60.6/lib/pony/0.60.6/bin/../packages" -Wl,-rpath,"/nix/store/45bha8hap251kx9ax05m8nb70s11xm9d-ponyc-0.60.6/lib/pony/0.60.6/bin/../packages" -L"/nix/store/6p1kgv87lpm93iy7p7ijfda2l0vb4mya-pcre2-10.46/lib" -Wl,-rpath,"/nix/store/6p1kgv87lpm93iy7p7ijfda2l0vb4mya-pcre2-10.46/lib" -L"/nix/store/5zl8qqll2yv6v9k7k3h1c131x8xw6pvk-openssl-3.6.1/lib" -Wl,-rpath,"/nix/sto
make: *** [Makefile:76: build/release/corral] Error 255
```

Seems related? https://hydra.nixos.org/build/323001724/nixlog/2
