From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coccinelle: 1.3.0 -> 1.3.1
Date: Wed, 15 Apr 2026 18:36:40 +0000
Message-ID: <464929.c4254534667@nixpkgs.nixlore.dev>
In-Reply-To: <464929@nixpkgs.nixlore.dev>
References: <464929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464929#issuecomment-4254534667
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 464929`
Commit: `3210c83024ae9acd2d3693f17d1ffbca03bdaaa2`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- linuxKernel.packages.linux_5_10.drbd

  :x: 4 packages failed to build:

- linuxKernel.packages.linux_6_19.drbd
- linuxKernel.packages.linux_7_0.drbd
- linuxKernel.packages.linux_xanmod_latest.drbd (linuxKernel.packages.linux_xanmod_stable.drbd)
- linuxKernel.packages.linux_zen.drbd

  :white_check_mark: 13 packages built:

- coccinelle
- cvehound
- cvehound.dist
- linuxKernel.packages.linux_5_15.drbd
- linuxKernel.packages.linux_6_1.drbd
- linuxKernel.packages.linux_6_12.drbd
- linuxKernel.packages.linux_6_18.drbd
- linuxKernel.packages.linux_6_6.drbd
- linuxKernel.packages.linux_xanmod.drbd
- nixpkgs-manual
- tests.makeHardcodeGsettingsPatch.basic
- tests.makeHardcodeGsettingsPatch.existsFn
- tests.makeHardcodeGsettingsPatch.patches

---

Error logs: `x86_64-linux`

linuxKernel.packages.linux_6_19.drbd
<pre>drbd_transport_lb-tcp.c:626:37: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
drbd_transport_lb-tcp.c:632:40: error: passing argument 2 of &#x27;sock-&gt;ops-&gt;connect&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  632 |         what = &quot;connect&quot;;
      |                                        ^
      |                                        |
      |                                        struct sockaddr *
drbd_transport_lb-tcp.c:632:40: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
drbd_transport_lb-tcp.c: In function &#x27;dtl_init_listener&#x27;:
drbd_transport_lb-tcp.c:1081:38: error: passing argument 2 of &#x27;s_listen-&gt;ops-&gt;bind&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
 1081 |
      |                                      ^
      |                                      |
      |                                      struct sockaddr *
drbd_transport_lb-tcp.c:1081:38: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
make[4]: *** [/nix/store/x329xhsd3bb7qr30zxlvmwi177dcl9af-linux-6.19.12-dev/lib/modules/6.19.12/source/scripts/Makefile.build:289: drbd_transport_lb-tcp.o] Error 1
make[3]: *** [/nix/store/x329xhsd3bb7qr30zxlvmwi177dcl9af-linux-6.19.12-dev/lib/modules/6.19.12/source/Makefile:2065: .] Error 2
make[2]: *** [/nix/store/x329xhsd3bb7qr30zxlvmwi177dcl9af-linux-6.19.12-dev/lib/modules/6.19.12/source/Makefile:248: __sub-make] Error 2
make[1]: *** [Makefile:248: kbuild] Error 2
make[1]: Leaving directory &#x27;/build/drbd-9.2.16/drbd&#x27;
make: *** [Makefile:131: module] Error 2</pre>

linuxKernel.packages.linux_7_0.drbd
<pre>drbd_transport_lb-tcp.c:626:37: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
drbd_transport_lb-tcp.c:632:40: error: passing argument 2 of &#x27;sock-&gt;ops-&gt;connect&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  632 |         what = &quot;connect&quot;;
      |                                        ^
      |                                        |
      |                                        struct sockaddr *
drbd_transport_lb-tcp.c:632:40: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
drbd_transport_lb-tcp.c: In function &#x27;dtl_init_listener&#x27;:
drbd_transport_lb-tcp.c:1081:38: error: passing argument 2 of &#x27;s_listen-&gt;ops-&gt;bind&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
 1081 |
      |                                      ^
      |                                      |
      |                                      struct sockaddr *
drbd_transport_lb-tcp.c:1081:38: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
make[4]: *** [/nix/store/ka67fpq075asbabcs5mih1m7aw8swa61-linux-7.0-dev/lib/modules/7.0.0/source/scripts/Makefile.build:289: drbd_transport_lb-tcp.o] Error 1
make[3]: *** [/nix/store/ka67fpq075asbabcs5mih1m7aw8swa61-linux-7.0-dev/lib/modules/7.0.0/source/Makefile:2105: .] Error 2
make[2]: *** [/nix/store/ka67fpq075asbabcs5mih1m7aw8swa61-linux-7.0-dev/lib/modules/7.0.0/source/Makefile:248: __sub-make] Error 2
make[1]: *** [Makefile:248: kbuild] Error 2
make[1]: Leaving directory &#x27;/build/drbd-9.2.16/drbd&#x27;
make: *** [Makefile:131: module] Error 2</pre>

linuxKernel.packages.linux_xanmod_latest.drbd
<pre>drbd_transport_lb-tcp.c:626:37: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
drbd_transport_lb-tcp.c:632:40: error: passing argument 2 of &#x27;sock-&gt;ops-&gt;connect&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  632 |         what = &quot;connect&quot;;
      |                                        ^
      |                                        |
      |                                        struct sockaddr *
drbd_transport_lb-tcp.c:632:40: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
drbd_transport_lb-tcp.c: In function &#x27;dtl_init_listener&#x27;:
drbd_transport_lb-tcp.c:1081:38: error: passing argument 2 of &#x27;s_listen-&gt;ops-&gt;bind&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
 1081 |
      |                                      ^
      |                                      |
      |                                      struct sockaddr *
drbd_transport_lb-tcp.c:1081:38: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
make[4]: *** [/nix/store/1fk70mhf32mb6l0anv129jlwasbxklqk-linux-xanmod-6.19.12-dev/lib/modules/6.19.12-xanmod1/source/scripts/Makefile.build:289: drbd_transport_lb-tcp.o] Error 1
make[3]: *** [/nix/store/1fk70mhf32mb6l0anv129jlwasbxklqk-linux-xanmod-6.19.12-dev/lib/modules/6.19.12-xanmod1/source/Makefile:2070: .] Error 2
make[2]: *** [/nix/store/1fk70mhf32mb6l0anv129jlwasbxklqk-linux-xanmod-6.19.12-dev/lib/modules/6.19.12-xanmod1/source/Makefile:248: __sub-make] Error 2
make[1]: *** [Makefile:248: kbuild] Error 2
make[1]: Leaving directory &#x27;/build/drbd-9.2.16/drbd&#x27;
make: *** [Makefile:131: module] Error 2</pre>

linuxKernel.packages.linux_zen.drbd
<pre>drbd_transport_lb-tcp.c:626:37: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
drbd_transport_lb-tcp.c:632:40: error: passing argument 2 of &#x27;sock-&gt;ops-&gt;connect&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
  632 |         what = &quot;connect&quot;;
      |                                        ^
      |                                        |
      |                                        struct sockaddr *
drbd_transport_lb-tcp.c:632:40: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
drbd_transport_lb-tcp.c: In function &#x27;dtl_init_listener&#x27;:
drbd_transport_lb-tcp.c:1081:38: error: passing argument 2 of &#x27;s_listen-&gt;ops-&gt;bind&#x27; from incompatible pointer type [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wincompatible-pointer-types-Wincompatible-pointer-types8;;]
 1081 |
      |                                      ^
      |                                      |
      |                                      struct sockaddr *
drbd_transport_lb-tcp.c:1081:38: note: expected &#x27;struct sockaddr_unsized *&#x27; but argument is of type &#x27;struct sockaddr *&#x27;
make[4]: *** [/nix/store/sgpbjcsraa9xcn9khi9zjkr16zqj71zy-linux-zen-6.19.11-dev/lib/modules/6.19.11-zen1/source/scripts/Makefile.build:289: drbd_transport_lb-tcp.o] Error 1
make[3]: *** [/nix/store/sgpbjcsraa9xcn9khi9zjkr16zqj71zy-linux-zen-6.19.11-dev/lib/modules/6.19.11-zen1/source/Makefile:2063: .] Error 2
make[2]: *** [/nix/store/sgpbjcsraa9xcn9khi9zjkr16zqj71zy-linux-zen-6.19.11-dev/lib/modules/6.19.11-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: *** [Makefile:248: kbuild] Error 2
make[1]: Leaving directory &#x27;/build/drbd-9.2.16/drbd&#x27;
make: *** [Makefile:131: module] Error 2</pre>
