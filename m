From: "rake5k" <rake5k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hid-fanatecff: Init at 0.2.2
Date: Sun, 17 Aug 2025 21:51:41 +0000
Message-ID: <434560.c3194674853@nixpkgs.nixlore.dev>
In-Reply-To: <434560@nixpkgs.nixlore.dev>
References: <434560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434560#issuecomment-3194674853
X-GitHub-Login: rake5k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 434560`
Commit: `41be648168cce6326516ddc1dd8d36ef38c7e2e7`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- linuxKernel.packages.linux_5_4_hardened.hid-fanatecff

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 7 packages failed to build:

- linuxKernel.packages.linux_5_10.hid-fanatecff
- linuxKernel.packages.linux_5_10_hardened.hid-fanatecff
- linuxKernel.packages.linux_5_15.hid-fanatecff
- linuxKernel.packages.linux_5_15_hardened.hid-fanatecff
- linuxKernel.packages.linux_5_4.hid-fanatecff
- linuxKernel.packages.linux_latest_libre.hid-fanatecff
- linuxKernel.packages.linux_libre.hid-fanatecff

  :white_check_mark: 12 packages built:

- linuxKernel.packages.linux_6_1.hid-fanatecff
- linuxKernel.packages.linux_6_12.hid-fanatecff
- linuxKernel.packages.linux_hardened.hid-fanatecff (linuxKernel.packages.linux_6_12_hardened.hid-fanatecff)
- linuxKernel.packages.linux_6_15.hid-fanatecff
- linuxKernel.packages.linux_6_16.hid-fanatecff
- linuxKernel.packages.linux_6_1_hardened.hid-fanatecff
- linuxKernel.packages.linux_6_6.hid-fanatecff
- linuxKernel.packages.linux_6_6_hardened.hid-fanatecff
- linuxKernel.packages.linux_lqx.hid-fanatecff
- linuxKernel.packages.linux_xanmod.hid-fanatecff
- linuxKernel.packages.linux_xanmod_latest.hid-fanatecff (linuxKernel.packages.linux_xanmod_stable.hid-fanatecff)
- linuxKernel.packages.linux_zen.hid-fanatecff

---

Error logs: `x86_64-linux`

linuxKernel.packages.linux_5_10.hid-fanatecff
<pre>/build/source/hid-ftec.c:440:9: warning: ISO C90 forbids mixed declarations and code [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeclaration-after-statement-Wdeclaration-after-statement8;;]
  440 |         struct ff_effect *effect; \
      |         ^~~~~~
/build/source/hid-ftec.c:584:17: note: in expansion of macro 'get_effect'
  584 |                 get_effect
      |                 ^~~~~~~~~~
/build/source/hid-ftec.c:601:33: error: 'for' loop initial declarations are only allowed in C99 or C11 mode
  601 |                                 for (size_t i = 0; i < ARRAY_SIZE(drv_data->client.effects); ++i) {
      |                                 ^~~
/build/source/hid-ftec.c:627:25: error: 'for' loop initial declarations are only allowed in C99 or C11 mode
  627 |                         for (size_t i = 0; i < ARRAY_SIZE(drv_data->client.effects); ++i) {
      |                         ^~~
/build/source/hid-ftec.c: In function 'ftec_create_client_hid':
/build/source/hid-ftec.c:661:32: warning: assignment discards 'const' qualifier from pointer target type [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdiscarded-qualifiers-Wdiscarded-qualifiers8;;]
  661 |         client_hdev->ll_driver = &ftec_client_ll_driver;
      |                                ^
make[3]: *** [/nix/store/w89j3yvpfdikviwn9f6jyxxak1cmqqrf-linux-5.10.240-dev/lib/modules/5.10.240/source/scripts/Makefile.build:286: /build/source/hid-ftec.o] Error 1
make[2]: *** [/nix/store/w89j3yvpfdikviwn9f6jyxxak1cmqqrf-linux-5.10.240-dev/lib/modules/5.10.240/source/Makefile:1851: /build/source] Error 2
make[1]: *** [/nix/store/w89j3yvpfdikviwn9f6jyxxak1cmqqrf-linux-5.10.240-dev/lib/modules/5.10.240/source/Makefile:192: __sub-make] Error 2
make: *** [Makefile:8: default] Error 2</pre>

linuxKernel.packages.linux_5_10_hardened.hid-fanatecff
<pre>/build/source/hid-ftec.c:440:9: warning: ISO C90 forbids mixed declarations and code [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeclaration-after-statement-Wdeclaration-after-statement8;;]
  440 |         struct ff_effect *effect; \
      |         ^~~~~~
/build/source/hid-ftec.c:584:17: note: in expansion of macro 'get_effect'
  584 |                 get_effect
      |                 ^~~~~~~~~~
/build/source/hid-ftec.c:601:33: error: 'for' loop initial declarations are only allowed in C99 or C11 mode
  601 |                                 for (size_t i = 0; i < ARRAY_SIZE(drv_data->client.effects); ++i) {
      |                                 ^~~
/build/source/hid-ftec.c:627:25: error: 'for' loop initial declarations are only allowed in C99 or C11 mode
  627 |                         for (size_t i = 0; i < ARRAY_SIZE(drv_data->client.effects); ++i) {
      |                         ^~~
/build/source/hid-ftec.c: In function 'ftec_create_client_hid':
/build/source/hid-ftec.c:661:32: warning: assignment discards 'const' qualifier from pointer target type [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdiscarded-qualifiers-Wdiscarded-qualifiers8;;]
  661 |         client_hdev->ll_driver = &ftec_client_ll_driver;
      |                                ^
make[3]: *** [/nix/store/mz1c864bigkdshy4016k1caadj6jjxfk-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/source/scripts/Makefile.build:286: /build/source/hid-ftec.o] Error 1
make[2]: *** [/nix/store/mz1c864bigkdshy4016k1caadj6jjxfk-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/source/Makefile:1852: /build/source] Error 2
make[1]: *** [/nix/store/mz1c864bigkdshy4016k1caadj6jjxfk-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/source/Makefile:192: __sub-make] Error 2
make: *** [Makefile:8: default] Error 2</pre>

linuxKernel.packages.linux_5_15.hid-fanatecff
<pre>      |                 ^~~~~~~~~~
/build/source/hid-ftec.c:440:9: warning: ISO C90 forbids mixed declarations and code [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeclaration-after-statement-Wdeclaration-after-statement8;;]
  440 |         struct ff_effect *effect; \
      |         ^~~~~~
/build/source/hid-ftec.c:584:17: note: in expansion of macro 'get_effect'
  584 |                 get_effect
      |                 ^~~~~~~~~~
/build/source/hid-ftec.c:601:33: error: 'for' loop initial declarations are only allowed in C99 or C11 mode
  601 |                                 for (size_t i = 0; i < ARRAY_SIZE(drv_data->client.effects); ++i) {
      |                                 ^~~
/build/source/hid-ftec.c:627:25: error: 'for' loop initial declarations are only allowed in C99 or C11 mode
  627 |                         for (size_t i = 0; i < ARRAY_SIZE(drv_data->client.effects); ++i) {
      |                         ^~~
/build/source/hid-ftec.c: In function 'ftec_create_client_hid':
/build/source/hid-ftec.c:661:32: warning: assignment discards 'const' qualifier from pointer target type [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdiscarded-qualifiers-Wdiscarded-qualifiers8;;]
  661 |         client_hdev->ll_driver = &ftec_client_ll_driver;
      |                                ^
make[2]: *** [/nix/store/bayh2q8sd03vikp29500fsj67d40qdva-linux-5.15.189-dev/lib/modules/5.15.189/source/scripts/Makefile.build:289: /build/source/hid-ftec.o] Error 1
make[1]: *** [/nix/store/bayh2q8sd03vikp29500fsj67d40qdva-linux-5.15.189-dev/lib/modules/5.15.189/source/Makefile:1926: /build/source] Error 2
make: *** [Makefile:8: default] Error 2</pre>

linuxKernel.packages.linux_5_15_hardened.hid-fanatecff
<pre>      |                 ^~~~~~~~~~
/build/source/hid-ftec.c:440:9: warning: ISO C90 forbids mixed declarations and code [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeclaration-after-statement-Wdeclaration-after-statement8;;]
  440 |         struct ff_effect *effect; \
      |         ^~~~~~
/build/source/hid-ftec.c:584:17: note: in expansion of macro 'get_effect'
  584 |                 get_effect
      |                 ^~~~~~~~~~
/build/source/hid-ftec.c:601:33: error: 'for' loop initial declarations are only allowed in C99 or C11 mode
  601 |                                 for (size_t i = 0; i < ARRAY_SIZE(drv_data->client.effects); ++i) {
      |                                 ^~~
/build/source/hid-ftec.c:627:25: error: 'for' loop initial declarations are only allowed in C99 or C11 mode
  627 |                         for (size_t i = 0; i < ARRAY_SIZE(drv_data->client.effects); ++i) {
      |                         ^~~
/build/source/hid-ftec.c: In function 'ftec_create_client_hid':
/build/source/hid-ftec.c:661:32: warning: assignment discards 'const' qualifier from pointer target type [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdiscarded-qualifiers-Wdiscarded-qualifiers8;;]
  661 |         client_hdev->ll_driver = &ftec_client_ll_driver;
      |                                ^
make[2]: *** [/nix/store/6lrk8wyj3dgn215v69nylc5389wd4mk6-linux-hardened-5.15.185-dev/lib/modules/5.15.185-hardened1/source/scripts/Makefile.build:289: /build/source/hid-ftec.o] Error 1
make[1]: *** [/nix/store/6lrk8wyj3dgn215v69nylc5389wd4mk6-linux-hardened-5.15.185-dev/lib/modules/5.15.185-hardened1/source/Makefile:1926: /build/source] Error 2
make: *** [Makefile:8: default] Error 2</pre>

linuxKernel.packages.linux_5_4.hid-fanatecff
<pre>/build/source/hid-ftec.c:440:9: warning: ISO C90 forbids mixed declarations and code [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeclaration-after-statement-Wdeclaration-after-statement8;;]
  440 |         struct ff_effect *effect; \
      |         ^~~~~~
/build/source/hid-ftec.c:584:17: note: in expansion of macro 'get_effect'
  584 |                 get_effect
      |                 ^~~~~~~~~~
/build/source/hid-ftec.c:601:33: error: 'for' loop initial declarations are only allowed in C99 or C11 mode
  601 |                                 for (size_t i = 0; i < ARRAY_SIZE(drv_data->client.effects); ++i) {
      |                                 ^~~
/build/source/hid-ftec.c:627:25: error: 'for' loop initial declarations are only allowed in C99 or C11 mode
  627 |                         for (size_t i = 0; i < ARRAY_SIZE(drv_data->client.effects); ++i) {
      |                         ^~~
/build/source/hid-ftec.c: In function 'ftec_create_client_hid':
/build/source/hid-ftec.c:661:32: warning: assignment discards 'const' qualifier from pointer target type [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdiscarded-qualifiers-Wdiscarded-qualifiers8;;]
  661 |         client_hdev->ll_driver = &ftec_client_ll_driver;
      |                                ^
make[3]: *** [/nix/store/5kfwdvml0yjys299nxccq12v1w6azwhk-linux-5.4.296-dev/lib/modules/5.4.296/source/scripts/Makefile.build:262: /build/source/hid-ftec.o] Error 1
make[2]: *** [/nix/store/5kfwdvml0yjys299nxccq12v1w6azwhk-linux-5.4.296-dev/lib/modules/5.4.296/source/Makefile:1770: /build/source] Error 2
make[1]: *** [/nix/store/5kfwdvml0yjys299nxccq12v1w6azwhk-linux-5.4.296-dev/lib/modules/5.4.296/source/Makefile:186: sub-make] Error 2
make: *** [Makefile:8: default] Error 2</pre>
