From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebsockets: Fix darwin dylib install names
Date: Mon, 15 Jun 2026 11:32:14 +0000
Message-ID: <531947.c4707479191@nixpkgs.nixlore.dev>
In-Reply-To: <531947@nixpkgs.nixlore.dev>
References: <531947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531947#issuecomment-4707479191
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 531947`
Commit: [`2cf217562a91633258162564c18e1bfd4fe0ed48`](https://github.com/NixOS/nixpkgs/commit/2cf217562a91633258162564c18e1bfd4fe0ed48) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2cf217562a91633258162564c18e1bfd4fe0ed48..pull/531947/head))
Merge: [`90b3cfa09e03671ff24a3172f77d7ad4e53534e9`](https://github.com/NixOS/nixpkgs/commit/90b3cfa09e03671ff24a3172f77d7ad4e53534e9)

Logs: https://github.com/afh/nixpkgs-review-gha/actions/runs/27542360643

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- driftnet

  :white_check_mark: 7 packages built:

- chickenPackages_5.chickenEggs.mosquitto
- clive
- guile-mqtt
- libwebsockets
- mosquitto
- ttyd
- vhs

---

driftnet
<pre>  327 |   #define PCAP_DEPRECATED(msg)  __attribute__((deprecated(msg)))
      |                                                ^
1 warning generated.
  AR       libnetwork.a
make[2]: Leaving directory &#x27;/nix/build/nix-5719-1232470616/source/src/network&#x27;
Making all in media
make[2]: Entering directory &#x27;/nix/build/nix-5719-1232470616/source/src/media&#x27;
  CC       media.o
  CC       image.o
  CC       audio.o
image.c:18:10: fatal error: &#x27;byteswap.h&#x27; file not found
   18 | #include &lt;byteswap.h&gt;
      |          ^~~~~~~~~~~~
1 error generated.
make[2]: *** [Makefile:641: image.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory &#x27;/nix/build/nix-5719-1232470616/source/src/media&#x27;
make[1]: *** [Makefile:463: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-5719-1232470616/source/src&#x27;
make: *** [Makefile:435: all-recursive] Error 1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- driftnet

  :white_check_mark: 7 packages built:

- chickenPackages_5.chickenEggs.mosquitto
- clive
- guile-mqtt
- libwebsockets
- mosquitto
- ttyd
- vhs

---

driftnet
<pre>      |                                                ^
1 warning generated.
  AR       libnetwork.a
make[2]: Leaving directory &#x27;/nix/build/nix-7870-1173908377/source/src/network&#x27;
Making all in media
make[2]: Entering directory &#x27;/nix/build/nix-7870-1173908377/source/src/media&#x27;
  CC       image.o
  CC       media.o
  CC       audio.o
  CC       mpeghdr.o
image.c:18:10: fatal error: &#x27;byteswap.h&#x27; file not found
   18 | #include &lt;byteswap.h&gt;
      |          ^~~~~~~~~~~~
1 error generated.
make[2]: *** [Makefile:641: image.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory &#x27;/nix/build/nix-7870-1173908377/source/src/media&#x27;
make[1]: *** [Makefile:463: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-7870-1173908377/source/src&#x27;
make: *** [Makefile:435: all-recursive] Error 1</pre>
