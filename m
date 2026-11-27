From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] transmission_4: build web UI from source
Date: Fri, 27 Nov 2026 02:28:35 +0000
Message-ID: <593467.c7208157126@nixpkgs.nixlore.dev>
In-Reply-To: <593467@nixpkgs.nixlore.dev>
References: <593467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593467#issuecomment-7208157126
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 593467`
Commit: `9a71fe5dfb5887be503bb623447a6b0697196774`

---
### `x86_64-linux`

  ✅ 6 packages built:

- fragments
- transmission_4
- transmission_4-gtk
- transmission_4-qt (transmission_4-qt5)
- libtransmission_4
- transmission_4-qt6

---
### `aarch64-linux`

  ✅ 6 packages built:

- libtransmission_4
- transmission_4
- transmission_4-gtk
- transmission_4-qt (transmission_4-qt5)
- transmission_4-qt6
- fragments

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- transmission_4-qt (transmission_4-qt5)

  ✅ 4 packages built:

- libtransmission_4
- transmission_4
- transmission_4-gtk
- transmission_4-qt6

---

transmission_4-qt
<pre>      bribri::CGImageToQImage(CGImage*) in libtransmission-qt-lib.a(NativeIconMac.mm.o)
  &quot;_CGImageGetHeight&quot;, referenced from:
      bribri::CGImageToQImage(CGImage*) in libtransmission-qt-lib.a(NativeIconMac.mm.o)
  &quot;_CGImageGetWidth&quot;, referenced from:
      bribri::CGImageToQImage(CGImage*) in libtransmission-qt-lib.a(NativeIconMac.mm.o)
  &quot;_NSFontWeightRegular&quot;, referenced from:
      loadSFSymbol(QString, int) in libtransmission-qt-lib.a(NativeIconMac.mm.o)
  &quot;_OBJC_CLASS_$_NSColor&quot;, referenced from:
      objc-class-ref in libtransmission-qt-lib.a(NativeIconMac.mm.o)
  &quot;_OBJC_CLASS_$_NSImage&quot;, referenced from:
      objc-class-ref in libtransmission-qt-lib.a(NativeIconMac.mm.o)
  &quot;_OBJC_CLASS_$_NSImageSymbolConfiguration&quot;, referenced from:
      objc-class-ref in libtransmission-qt-lib.a(NativeIconMac.mm.o)
  &quot;_kCGColorSpaceSRGB&quot;, referenced from:
      bribri::CGImageToQImage(CGImage*) in libtransmission-qt-lib.a(NativeIconMac.mm.o)
ld: symbol(s) not found for architecture arm64
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [qt/CMakeFiles/transmission-qt.dir/build.make:173: qt/transmission-qt] Error 1
make[1]: *** [CMakeFiles/Makefile2:1179: qt/CMakeFiles/transmission-qt.dir/all] Error 2
make: *** [Makefile:166: all] Error 2</pre>
