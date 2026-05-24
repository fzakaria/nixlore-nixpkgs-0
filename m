From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drbd driver: 9.2.16 -> 9.3.2
Date: Sun, 24 May 2026 13:22:46 +0000
Message-ID: <515561.c4528839250@nixpkgs.nixlore.dev>
In-Reply-To: <515561@nixpkgs.nixlore.dev>
References: <515561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515561#issuecomment-4528839250
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 515561`
Commit: `880f52a4dae4175474df9aa60dc3dae5086239dc`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- linuxPackages.drbd (linuxKernel.packages.linux_6_18.drbd)
- linuxPackages_xanmod.drbd (linuxKernel.packages.linux_xanmod.drbd)

  :white_check_mark: 8 packages built:

- linuxKernel.packages.linux_5_10.drbd
- linuxKernel.packages.linux_5_15.drbd
- linuxKernel.packages.linux_6_1.drbd
- linuxKernel.packages.linux_6_12.drbd
- linuxKernel.packages.linux_6_6.drbd
- linuxPackages_latest.drbd (linuxKernel.packages.linux_7_0.drbd)
- linuxPackages_xanmod_latest.drbd (linuxKernel.packages.linux_xanmod_latest.drbd, linuxPackages_xanmod_stable.drbd)
- linuxPackages_zen.drbd (linuxKernel.packages.linux_zen.drbd)

---

linuxPackages.drbd
<pre>  CC [M]  drbd_interval.o
  CC [M]  drbd_state.o
  CC [M]  drbd_nla.o
drbd_sender.c: In function &#x27;fifo_alloc&#x27;:
drbd_sender.c:840:7: error: implicit declaration of function &#x27;kzalloc_flex&#x27;; did you mean &#x27;kzalloc_objs&#x27;? [-Wimplicit-function-declaration]
  840 |
      |       ^
      |       kzalloc_objs
drbd_sender.c:840:25: error: &#x27;values&#x27; undeclared (first use in this function)
  840 |
      |                         ^
drbd_sender.c:840:25: note: each undeclared identifier is reported only once for each function it appears in
  CC [M]  drbd_transport.o
make[4]: *** [/nix/store/zg7swx5ihrjn5zgig4vsyy0hhffr4iya-linux-6.18.33-dev/lib/modules/6.18.33/source/scripts/Makefile.build:287: drbd_sender.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/zg7swx5ihrjn5zgig4vsyy0hhffr4iya-linux-6.18.33-dev/lib/modules/6.18.33/source/Makefile:2026: .] Error 2
make[2]: *** [/nix/store/zg7swx5ihrjn5zgig4vsyy0hhffr4iya-linux-6.18.33-dev/lib/modules/6.18.33/source/Makefile:248: __sub-make] Error 2
make[1]: *** [Makefile:248: kbuild] Error 2
make[1]: Leaving directory &#x27;/build/drbd-9.3.2/drbd&#x27;
make: *** [Makefile:127: module] Error 2</pre>

linuxPackages_xanmod.drbd
<pre>  CC [M]  drbd_interval.o
  CC [M]  drbd_state.o
  CC [M]  drbd_nla.o
drbd_sender.c: In function &#x27;fifo_alloc&#x27;:
drbd_sender.c:840:7: error: implicit declaration of function &#x27;kzalloc_flex&#x27;; did you mean &#x27;kzalloc_objs&#x27;? [-Wimplicit-function-declaration]
  840 |
      |       ^
      |       kzalloc_objs
drbd_sender.c:840:25: error: &#x27;values&#x27; undeclared (first use in this function)
  840 |
      |                         ^
drbd_sender.c:840:25: note: each undeclared identifier is reported only once for each function it appears in
  CC [M]  drbd_transport.o
make[4]: *** [/nix/store/1v0gkghql56dg884fkvgfjss7chc9y99-linux-xanmod-6.18.33-dev/lib/modules/6.18.33-xanmod1/source/scripts/Makefile.build:287: drbd_sender.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/1v0gkghql56dg884fkvgfjss7chc9y99-linux-xanmod-6.18.33-dev/lib/modules/6.18.33-xanmod1/source/Makefile:2031: .] Error 2
make[2]: *** [/nix/store/1v0gkghql56dg884fkvgfjss7chc9y99-linux-xanmod-6.18.33-dev/lib/modules/6.18.33-xanmod1/source/Makefile:248: __sub-make] Error 2
make[1]: *** [Makefile:248: kbuild] Error 2
make[1]: Leaving directory &#x27;/build/drbd-9.3.2/drbd&#x27;
make: *** [Makefile:127: module] Error 2</pre>
