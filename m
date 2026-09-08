From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsStatic.st: fix build
Date: Tue, 08 Sep 2026 20:22:23 +0000
Message-ID: <556392.c5591356627@nixpkgs.nixlore.dev>
In-Reply-To: <556392@nixpkgs.nixlore.dev>
References: <556392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556392#issuecomment-5591356627
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 556392 --checkout base --package pkgsStatic.st`
Commit: `c62aad2e6d3d167cc19f0e03bd124b9dd0e1481a`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- pkgsStatic.st

---

pkgsStatic.st
<pre>/nix/store/sizcjfzal7p4qah8w30k403rnckvjyfd-x86_64-unknown-linux-musl-binutils-2.46/bin/x86_64-unknown-linux-musl-ld.bfd: (.text+0x863): undefined reference to `XRenderFindVisualFormat&#x27;
/nix/store/sizcjfzal7p4qah8w30k403rnckvjyfd-x86_64-unknown-linux-musl-binutils-2.46/bin/x86_64-unknown-linux-musl-ld.bfd: (.text+0x90c): undefined reference to `XRenderFindVisualFormat&#x27;
/nix/store/sizcjfzal7p4qah8w30k403rnckvjyfd-x86_64-unknown-linux-musl-binutils-2.46/bin/x86_64-unknown-linux-musl-ld.bfd: (.text+0x937): undefined reference to `XRenderQueryVersion&#x27;
/nix/store/sizcjfzal7p4qah8w30k403rnckvjyfd-x86_64-unknown-linux-musl-binutils-2.46/bin/x86_64-unknown-linux-musl-ld.bfd: (.text+0x9a1): undefined reference to `XRenderFindFormat&#x27;
/nix/store/sizcjfzal7p4qah8w30k403rnckvjyfd-x86_64-unknown-linux-musl-binutils-2.46/bin/x86_64-unknown-linux-musl-ld.bfd: /nix/store/zjk528xk25yilpqavdkag66lw43cxa0b-libxft-static-x86_64-unknown-linux-musl-2.3.9/lib/libXft.a(xftdpy.o): in function `XftDefaultSubstitute&#x27;:
(.text+0x1477): undefined reference to `XRenderQuerySubpixelOrder&#x27;
/nix/store/sizcjfzal7p4qah8w30k403rnckvjyfd-x86_64-unknown-linux-musl-binutils-2.46/bin/x86_64-unknown-linux-musl-ld.bfd: /nix/store/zjk528xk25yilpqavdkag66lw43cxa0b-libxft-static-x86_64-unknown-linux-musl-2.3.9/lib/libXft.a(xftcore.o): in function `XftGlyphCore&#x27;:
(.text+0x26c0): undefined reference to `XGetImage&#x27;
/nix/store/sizcjfzal7p4qah8w30k403rnckvjyfd-x86_64-unknown-linux-musl-binutils-2.46/bin/x86_64-unknown-linux-musl-ld.bfd: (.text+0x2869): undefined reference to `XPutImage&#x27;
/nix/store/sizcjfzal7p4qah8w30k403rnckvjyfd-x86_64-unknown-linux-musl-binutils-2.46/bin/x86_64-unknown-linux-musl-ld.bfd: (.text+0x28bf): undefined reference to `XGetImage&#x27;
/nix/store/sizcjfzal7p4qah8w30k403rnckvjyfd-x86_64-unknown-linux-musl-binutils-2.46/bin/x86_64-unknown-linux-musl-ld.bfd: /nix/store/zjk528xk25yilpqavdkag66lw43cxa0b-libxft-static-x86_64-unknown-linux-musl-2.3.9/lib/libXft.a(xftcore.o): in function `XftGlyphSpecCore&#x27;:
(.text+0x2d65): undefined reference to `XGetImage&#x27;
/nix/store/sizcjfzal7p4qah8w30k403rnckvjyfd-x86_64-unknown-linux-musl-binutils-2.46/bin/x86_64-unknown-linux-musl-ld.bfd: (.text+0x2ecf): undefined reference to `XPutImage&#x27;
/nix/store/sizcjfzal7p4qah8w30k403rnckvjyfd-x86_64-unknown-linux-musl-binutils-2.46/bin/x86_64-unknown-linux-musl-ld.bfd: (.text+0x2f9e): undefined reference to `XGetImage&#x27;
/nix/store/sizcjfzal7p4qah8w30k403rnckvjyfd-x86_64-unknown-linux-musl-binutils-2.46/bin/x86_64-unknown-linux-musl-ld.bfd: /nix/store/zjk528xk25yilpqavdkag66lw43cxa0b-libxft-static-x86_64-unknown-linux-musl-2.3.9/lib/libXft.a(xftcore.o): in function `XftGlyphFontSpecCore&#x27;:
(.text+0x33f1): undefined reference to `XGetImage&#x27;
/nix/store/sizcjfzal7p4qah8w30k403rnckvjyfd-x86_64-unknown-linux-musl-binutils-2.46/bin/x86_64-unknown-linux-musl-ld.bfd: (.text+0x35f1): undefined reference to `XPutImage&#x27;
/nix/store/sizcjfzal7p4qah8w30k403rnckvjyfd-x86_64-unknown-linux-musl-binutils-2.46/bin/x86_64-unknown-linux-musl-ld.bfd: (.text+0x3723): undefined reference to `XGetImage&#x27;
collect2: error: ld returned 1 exit status
make: *** [Makefile:24: st] Error 1</pre>
