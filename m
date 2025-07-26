From: "petrzjunior" <petrzjunior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_6_12_hardened.dddvb: 0.9.38-pre.6 -> 0.9.40
Date: Sat, 26 Jul 2025 15:07:54 +0000
Message-ID: <428582.c3122031427@nixpkgs.nixlore.dev>
In-Reply-To: <428582@nixpkgs.nixlore.dev>
References: <428582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428582#issuecomment-3122031427
X-GitHub-Login: petrzjunior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#428582](https://github.com/NixOS/nixpkgs/pull/428582)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 428582`

Logs: https://github.com/petrzjunior/nixpkgs-review-gha/actions/runs/16539567506

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- linuxPackages_latest.dddvb (linuxKernel.packages.linux_6_15.dddvb)
- linuxPackages_latest-libre.dddvb (linuxKernel.packages.linux_latest_libre.dddvb)
- linuxPackages-libre.dddvb (linuxKernel.packages.linux_libre.dddvb)
- linuxPackages_lqx.dddvb (linuxKernel.packages.linux_lqx.dddvb)
- linuxPackages_xanmod_latest.dddvb (linuxKernel.packages.linux_xanmod_latest.dddvb, linuxPackages_xanmod_stable.dddvb)
- linuxPackages_zen.dddvb (linuxKernel.packages.linux_zen.dddvb)

  :white_check_mark: 12 packages built:

- linuxKernel.packages.linux_5_10.dddvb
- linuxPackages_5_10_hardened.dddvb (linuxKernel.packages.linux_5_10_hardened.dddvb)
- linuxKernel.packages.linux_5_15.dddvb
- linuxPackages_5_15_hardened.dddvb (linuxKernel.packages.linux_5_15_hardened.dddvb)
- linuxKernel.packages.linux_5_4.dddvb
- linuxKernel.packages.linux_6_1.dddvb
- linuxPackages.dddvb (linuxKernel.packages.linux_6_12.dddvb)
- linuxPackages_hardened.dddvb (linuxPackages_6_12_hardened.dddvb)
- linuxPackages_6_1_hardened.dddvb (linuxKernel.packages.linux_6_1_hardened.dddvb)
- linuxKernel.packages.linux_6_6.dddvb
- linuxPackages_6_6_hardened.dddvb (linuxKernel.packages.linux_6_6_hardened.dddvb)
- linuxPackages_xanmod.dddvb (linuxKernel.packages.linux_xanmod.dddvb)

---

Error logs: `x86_64-linux`

linuxPackages_latest.dddvb
<pre>frontends/cxd2843.c:2689:22: error: redefinition of 'cxd2843_attach'
 2689 | struct dvb_frontend *cxd2843_attach(struct i2c_adapter *i2c,
      |                      ^~~~~~~~~~~~~~
In file included from frontends/cxd2843.c:44:
frontends/cxd2843.h:22:36: note: previous definition of 'cxd2843_attach' with type 'struct dvb_frontend *(struct i2c_adapter *, struct cxd2843_cfg *)'
   22 | static inline struct dvb_frontend *cxd2843_attach(struct i2c_adapter *i2c,
      |                                    ^~~~~~~~~~~~~~
make[5]: *** [/nix/store/icwlvc79236hzqw1i2920akrbjy6ahp5-linux-6.15.8-dev/lib/modules/6.15.8/source/scripts/Makefile.build:203: frontends/cxd2843.o] Error 1
make[5]: *** Waiting for unfinished jobs....
  CC [M]  ddbridge/dvb_netstream.o
  CC [M]  ddbridge/octonet-main.o
make[4]: *** [/nix/store/icwlvc79236hzqw1i2920akrbjy6ahp5-linux-6.15.8-dev/lib/modules/6.15.8/source/scripts/Makefile.build:461: frontends] Error 2
  LD [M]  ddbridge/ddbridge.o
  LD [M]  ddbridge/octonet.o
make[3]: *** [/nix/store/icwlvc79236hzqw1i2920akrbjy6ahp5-linux-6.15.8-dev/lib/modules/6.15.8/source/Makefile:2003: .] Error 2
make[2]: *** [/nix/store/icwlvc79236hzqw1i2920akrbjy6ahp5-linux-6.15.8-dev/lib/modules/6.15.8/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/build/source'
make[1]: *** [/nix/store/icwlvc79236hzqw1i2920akrbjy6ahp5-linux-6.15.8-dev/lib/modules/6.15.8/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/icwlvc79236hzqw1i2920akrbjy6ahp5-linux-6.15.8-dev/lib/modules/6.15.8/build'
make: *** [Makefile:18: all] Error 2</pre>

linuxPackages_lqx.dddvb
<pre>      |                      ^~~~~~~~~~~~~~
In file included from frontends/cxd2843.c:44:
frontends/cxd2843.h:22:36: note: previous definition of 'cxd2843_attach' with type 'struct dvb_frontend *(struct i2c_adapter *, struct cxd2843_cfg *)'
   22 | static inline struct dvb_frontend *cxd2843_attach(struct i2c_adapter *i2c,
      |                                    ^~~~~~~~~~~~~~
make[5]: *** [/nix/store/a3lvx98adkxc79sb2bz7cjyl5xbn6ygm-linux-lqx-6.15.7-dev/lib/modules/6.15.7-lqx1/source/scripts/Makefile.build:203: frontends/cxd2843.o] Error 1
make[5]: *** Waiting for unfinished jobs....
  CC [M]  ddbridge/ddbridge-sx8.o
  CC [M]  ddbridge/ddbridge-m4.o
make[4]: *** [/nix/store/a3lvx98adkxc79sb2bz7cjyl5xbn6ygm-linux-lqx-6.15.7-dev/lib/modules/6.15.7-lqx1/source/scripts/Makefile.build:461: frontends] Error 2
  CC [M]  ddbridge/dvb_netstream.o
  CC [M]  ddbridge/octonet-main.o
  LD [M]  ddbridge/ddbridge.o
  LD [M]  ddbridge/octonet.o
make[3]: *** [/nix/store/a3lvx98adkxc79sb2bz7cjyl5xbn6ygm-linux-lqx-6.15.7-dev/lib/modules/6.15.7-lqx1/source/Makefile:2001: .] Error 2
make[2]: *** [/nix/store/a3lvx98adkxc79sb2bz7cjyl5xbn6ygm-linux-lqx-6.15.7-dev/lib/modules/6.15.7-lqx1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/build/source'
make[1]: *** [/nix/store/a3lvx98adkxc79sb2bz7cjyl5xbn6ygm-linux-lqx-6.15.7-dev/lib/modules/6.15.7-lqx1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/a3lvx98adkxc79sb2bz7cjyl5xbn6ygm-linux-lqx-6.15.7-dev/lib/modules/6.15.7-lqx1/build'
make: *** [Makefile:18: all] Error 2</pre>

linuxPackages_xanmod_latest.dddvb
<pre>In file included from frontends/cxd2843.c:44:
frontends/cxd2843.h:22:36: note: previous definition of 'cxd2843_attach' with type 'struct dvb_frontend *(struct i2c_adapter *, struct cxd2843_cfg *)'
   22 | static inline struct dvb_frontend *cxd2843_attach(struct i2c_adapter *i2c,
      |                                    ^~~~~~~~~~~~~~
make[5]: *** [/nix/store/msgs4g17mx633jdz01w1hqqwgrb07g23-linux-xanmod-6.15.7-dev/lib/modules/6.15.7-xanmod1/source/scripts/Makefile.build:203: frontends/cxd2843.o] Error 1
make[5]: *** Waiting for unfinished jobs....
  CC [M]  ddbridge/ddbridge-mci.o
  CC [M]  ddbridge/ddbridge-sx8.o
make[4]: *** [/nix/store/msgs4g17mx633jdz01w1hqqwgrb07g23-linux-xanmod-6.15.7-dev/lib/modules/6.15.7-xanmod1/source/scripts/Makefile.build:461: frontends] Error 2
  CC [M]  ddbridge/ddbridge-m4.o
  CC [M]  ddbridge/dvb_netstream.o
  CC [M]  ddbridge/octonet-main.o
  LD [M]  ddbridge/ddbridge.o
  LD [M]  ddbridge/octonet.o
make[3]: *** [/nix/store/msgs4g17mx633jdz01w1hqqwgrb07g23-linux-xanmod-6.15.7-dev/lib/modules/6.15.7-xanmod1/source/Makefile:2008: .] Error 2
make[2]: *** [/nix/store/msgs4g17mx633jdz01w1hqqwgrb07g23-linux-xanmod-6.15.7-dev/lib/modules/6.15.7-xanmod1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/build/source'
make[1]: *** [/nix/store/msgs4g17mx633jdz01w1hqqwgrb07g23-linux-xanmod-6.15.7-dev/lib/modules/6.15.7-xanmod1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/msgs4g17mx633jdz01w1hqqwgrb07g23-linux-xanmod-6.15.7-dev/lib/modules/6.15.7-xanmod1/build'
make: *** [Makefile:18: all] Error 2</pre>

linuxPackages_zen.dddvb
<pre>frontends/cxd2843.c:2689:22: error: redefinition of 'cxd2843_attach'
 2689 | struct dvb_frontend *cxd2843_attach(struct i2c_adapter *i2c,
      |                      ^~~~~~~~~~~~~~
In file included from frontends/cxd2843.c:44:
frontends/cxd2843.h:22:36: note: previous definition of 'cxd2843_attach' with type 'struct dvb_frontend *(struct i2c_adapter *, struct cxd2843_cfg *)'
   22 | static inline struct dvb_frontend *cxd2843_attach(struct i2c_adapter *i2c,
      |                                    ^~~~~~~~~~~~~~
make[5]: *** [/nix/store/4nyf7isbp712jkwgdq79lrc187mx5rzg-linux-zen-6.15.7-dev/lib/modules/6.15.7-zen1/source/scripts/Makefile.build:203: frontends/cxd2843.o] Error 1
make[5]: *** Waiting for unfinished jobs....
  CC [M]  ddbridge/dvb_netstream.o
  CC [M]  ddbridge/octonet-main.o
make[4]: *** [/nix/store/4nyf7isbp712jkwgdq79lrc187mx5rzg-linux-zen-6.15.7-dev/lib/modules/6.15.7-zen1/source/scripts/Makefile.build:461: frontends] Error 2
  LD [M]  ddbridge/ddbridge.o
  LD [M]  ddbridge/octonet.o
make[3]: *** [/nix/store/4nyf7isbp712jkwgdq79lrc187mx5rzg-linux-zen-6.15.7-dev/lib/modules/6.15.7-zen1/source/Makefile:2001: .] Error 2
make[2]: *** [/nix/store/4nyf7isbp712jkwgdq79lrc187mx5rzg-linux-zen-6.15.7-dev/lib/modules/6.15.7-zen1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/build/source'
make[1]: *** [/nix/store/4nyf7isbp712jkwgdq79lrc187mx5rzg-linux-zen-6.15.7-dev/lib/modules/6.15.7-zen1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/4nyf7isbp712jkwgdq79lrc187mx5rzg-linux-zen-6.15.7-dev/lib/modules/6.15.7-zen1/build'
make: *** [Makefile:18: all] Error 2</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- linuxKernel.packages.linux_5_4.dddvb
- linuxPackages_latest.dddvb (linuxKernel.packages.linux_6_15.dddvb)
- linuxPackages_latest-libre.dddvb (linuxKernel.packages.linux_latest_libre.dddvb)
- linuxPackages-libre.dddvb (linuxKernel.packages.linux_libre.dddvb)

  :white_check_mark: 10 packages built:

- linuxKernel.packages.linux_5_10.dddvb
- linuxPackages_5_10_hardened.dddvb (linuxKernel.packages.linux_5_10_hardened.dddvb)
- linuxKernel.packages.linux_5_15.dddvb
- linuxPackages_5_15_hardened.dddvb (linuxKernel.packages.linux_5_15_hardened.dddvb)
- linuxKernel.packages.linux_6_1.dddvb
- linuxPackages.dddvb (linuxKernel.packages.linux_6_12.dddvb)
- linuxPackages_hardened.dddvb (linuxPackages_6_12_hardened.dddvb)
- linuxPackages_6_1_hardened.dddvb (linuxKernel.packages.linux_6_1_hardened.dddvb)
- linuxKernel.packages.linux_6_6.dddvb
- linuxPackages_6_6_hardened.dddvb (linuxKernel.packages.linux_6_6_hardened.dddvb)

---

Error logs: `aarch64-linux`

linuxPackages_latest.dddvb
<pre>   22 | static inline struct dvb_frontend *cxd2843_attach(struct i2c_adapter *i2c,
      |                                    ^~~~~~~~~~~~~~
make[5]: *** [/nix/store/r721h4ays2ak3n7dwd5h94ij10hb7r0m-linux-6.15.8-dev/lib/modules/6.15.8/source/scripts/Makefile.build:203: frontends/cxd2843.o] Error 1
make[5]: *** Waiting for unfinished jobs....
  CC [M]  ddbridge/ddbridge-mci.o
  CC [M]  ddbridge/ddbridge-sx8.o
make[4]: *** [/nix/store/r721h4ays2ak3n7dwd5h94ij10hb7r0m-linux-6.15.8-dev/lib/modules/6.15.8/source/scripts/Makefile.build:461: frontends] Error 2
  CC [M]  ddbridge/ddbridge-m4.o
  CC [M]  ddbridge/dvb_netstream.o
  CC [M]  ddbridge/octonet-main.o
  LD [M]  ddbridge/ddbridge.o
  LD [M]  ddbridge/octonet.o
/nix/store/5lx6wcf1i09vywwbg2rp4ig1dqikjii6-binutils-2.44/bin/ld/nix/store/5lx6wcf1i09vywwbg2rp4ig1dqikjii6-binutils-2.44/bin/ld: warning: : warning: -z relro-z relro ignored
 ignored
make[3]: *** [/nix/store/r721h4ays2ak3n7dwd5h94ij10hb7r0m-linux-6.15.8-dev/lib/modules/6.15.8/source/Makefile:2003: .] Error 2
make[2]: *** [/nix/store/r721h4ays2ak3n7dwd5h94ij10hb7r0m-linux-6.15.8-dev/lib/modules/6.15.8/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory '/build/source'
make[1]: *** [/nix/store/r721h4ays2ak3n7dwd5h94ij10hb7r0m-linux-6.15.8-dev/lib/modules/6.15.8/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/r721h4ays2ak3n7dwd5h94ij10hb7r0m-linux-6.15.8-dev/lib/modules/6.15.8/build'
make: *** [Makefile:18: all] Error 2</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
