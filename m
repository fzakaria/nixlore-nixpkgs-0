From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] treewide: use copyDesktopItems for desktop entry installation
Date: Sat, 14 Nov 2026 13:42:45 +0000
Message-ID: <565437.c6878146810@nixpkgs.nixlore.dev>
In-Reply-To: <565437@nixpkgs.nixlore.dev>
References: <565437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565437#issuecomment-6878146810
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 565437`
Commit: `cba1a3fddbb578c4bd8c3638cc0ea422b0712819`

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- tome2

  ✅ 30 packages built:

- ccemux
- ganttproject-bin
- jameica
- jmol
- jpexs
- keepass
- charles (charles5)
- hottext
- mrrescue
- golden-cheetah
- onlykey
- outfox
- psst
- qpaeq
- mlterm
- rxvt-unicode
- rxvt-unicode-unwrapped
- rxvt-unicode-unwrapped-emoji
- rxvt-unicode-emoji
- scid-vs-pc
- mlterm-wayland
- smartsynchronize
- leo-editor
- swingsane
- tensor
- ultrastar-creator
- squirrel-sql
- obsidian
- wayst
- stretchly

---

tome2
<pre>/build/source/src/util.cc:2586:17: note: here
 2586 |                 case 0x7F:
      |                 ^~~~
/build/source/src/xtra2.cc: In function &#x27;bool target_set(int)&#x27;:
/build/source/src/xtra2.cc:4444:49: warning: comparison of integer expressions of different signedness: &#x27;int&#x27; and &#x27;std::vector&lt;point&gt;::size_type&#x27; {aka &#x27;long unsigned int&#x27;} [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wno-sign-compare-Wsign-compare8;;]
 4444 |                                         if (++m == points.size())
      |                                             ~~~~^~~~~~~~~~~~~~~~
/build/source/src/util.cc:2548:24: warning: &#x27;char* __builtin_strncpy(char*, const char*, long unsigned int)&#x27; specified bound 100 equals destination size [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wno-stringop-truncation-Wstringop-truncation8;;]
 2548 |                 strncpy(complete_buf, buf, 100);
      |                        ^
/build/source/src/xtra2.cc:4481:43: warning: this statement may fall through [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wimplicit-fallthrough-Wimplicit-fallthrough=8;;]
 4481 |                                         x = p_ptr-&gt;px;
      |                                         ~~^~~~~~~~~~~
/build/source/src/xtra2.cc:4486:25: note: here
 4486 |                         case &#x27;o&#x27;:
      |                         ^~~~
make[2]: *** [src/CMakeFiles/game.dir/build.make:1381: src/CMakeFiles/game.dir/squeltch.cc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:201: src/CMakeFiles/game.dir/all] Error 2
make: *** [Makefile:136: all] Error 2</pre>
