From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hid-fanatecff: Init at 0.2.2
Date: Mon, 18 Aug 2025 16:31:10 +0000
Message-ID: <434560.c3197629305@nixpkgs.nixlore.dev>
In-Reply-To: <434560@nixpkgs.nixlore.dev>
References: <434560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434560#issuecomment-3197629305
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434560`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/17041729902

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434560-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/amgsv53cwbn6sar78vdcgysv6sw6l29h-hid-fanatecff-0.2.1 \
  /nix/store/2y93hjx2gjhq63mwrjm3yrm1d07b67ak-hid-fanatecff-0.2.1 \
  /nix/store/8vdaj5ghg9gs69mpba03wvq535wwk4hq-hid-fanatecff-0.2.1 \
  /nix/store/y90xvv1zxhk8d51m7x06m9n8fp28a5zq-hid-fanatecff-0.2.1 \
  /nix/store/7gynbz6rw9nqkxfj969xdiz10jpdn6jf-hid-fanatecff-0.2.1 \
  /nix/store/ff7q10sdq5c7aqqv2yqahy3s5yw8k4zb-hid-fanatecff-0.2.1 \
  /nix/store/3h100i56ixdqmcq4vi2yxvfk42zhcpy6-hid-fanatecff-0.2.1 \
  /nix/store/02fmv0daj84w2kj52q54j99f5k1ps27b-hid-fanatecff-0.2.1 \
  /nix/store/2xy74adrzpba4qmlzdqyldvwwnh9qcap-hid-fanatecff-0.2.1 \
  /nix/store/5vgxzdk0j3f3hbpxpn62541drsmpq6m6-hid-fanatecff-0.2.1 \
  /nix/store/xzfdfbbk8a1nc766qapd01acvfdxj1wa-hid-fanatecff-0.2.1 \
  /nix/store/x30d40rwr028f2isv29i5a5id0zr6ln4-hid-fanatecff-0.2.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434560-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1q6x8zd3w0wwwcl4fik5hf8l749b51pi-hid-fanatecff-0.2.1 \
  /nix/store/wvyzsfipig2idgq82v34wx1sigfxpi4z-hid-fanatecff-0.2.1 \
  /nix/store/zb834mlvglcsxqcs1y19xf0fvxv67ig4-hid-fanatecff-0.2.1 \
  /nix/store/jqpv3p21pippfw70l728r42w4mbkiwwg-hid-fanatecff-0.2.1 \
  /nix/store/15q970kspdi23wr5aiy4i928y10wjx1p-hid-fanatecff-0.2.1 \
  /nix/store/m56zg2pbd9bd5ja4wkhdnnrjc2rdj98w-hid-fanatecff-0.2.1 \
  /nix/store/d6w7ad0im3h655dj5l3bydk652p0icxh-hid-fanatecff-0.2.1 \
  /nix/store/r9k009mc5ciq37f0fjdhcm9i6j5pssin-hid-fanatecff-0.2.1
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 7 packages failed to build:

- linuxKernel.packages.linux_5_10.hid-fanatecff
- linuxPackages_5_10_hardened.hid-fanatecff (linuxKernel.packages.linux_5_10_hardened.hid-fanatecff)
- linuxKernel.packages.linux_5_15.hid-fanatecff
- linuxPackages_5_15_hardened.hid-fanatecff (linuxKernel.packages.linux_5_15_hardened.hid-fanatecff)
- linuxKernel.packages.linux_5_4.hid-fanatecff
- linuxPackages_latest-libre.hid-fanatecff (linuxKernel.packages.linux_latest_libre.hid-fanatecff)
- linuxPackages-libre.hid-fanatecff (linuxKernel.packages.linux_libre.hid-fanatecff)

  :white_check_mark: 12 packages built:

- linuxKernel.packages.linux_6_1.hid-fanatecff
- linuxPackages.hid-fanatecff (linuxKernel.packages.linux_6_12.hid-fanatecff)
- linuxPackages_hardened.hid-fanatecff (linuxPackages_6_12_hardened.hid-fanatecff)
- linuxKernel.packages.linux_6_15.hid-fanatecff
- linuxPackages_latest.hid-fanatecff (linuxKernel.packages.linux_6_16.hid-fanatecff)
- linuxPackages_6_1_hardened.hid-fanatecff (linuxKernel.packages.linux_6_1_hardened.hid-fanatecff)
- linuxKernel.packages.linux_6_6.hid-fanatecff
- linuxPackages_6_6_hardened.hid-fanatecff (linuxKernel.packages.linux_6_6_hardened.hid-fanatecff)
- linuxPackages_lqx.hid-fanatecff (linuxKernel.packages.linux_lqx.hid-fanatecff)
- linuxPackages_xanmod.hid-fanatecff (linuxKernel.packages.linux_xanmod.hid-fanatecff)
- linuxPackages_xanmod_latest.hid-fanatecff (linuxKernel.packages.linux_xanmod_latest.hid-fanatecff, linuxPackages_xanmod_stable.hid-fanatecff)
- linuxPackages_zen.hid-fanatecff (linuxKernel.packages.linux_zen.hid-fanatecff)

---

Error logs: `x86_64-linux`

linuxKernel.packages.linux_5_10.hid-fanatecff
<pre>  440 |         struct ff_effect *effect; \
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
make[1]: Leaving directory '/nix/store/w89j3yvpfdikviwn9f6jyxxak1cmqqrf-linux-5.10.240-dev/lib/modules/5.10.240/build'
make: *** [Makefile:8: default] Error 2</pre>

linuxPackages_5_10_hardened.hid-fanatecff
<pre>  440 |         struct ff_effect *effect; \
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
make[1]: Leaving directory '/nix/store/mz1c864bigkdshy4016k1caadj6jjxfk-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build'
make: *** [Makefile:8: default] Error 2</pre>

linuxKernel.packages.linux_5_15.hid-fanatecff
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
make[2]: *** [/nix/store/bayh2q8sd03vikp29500fsj67d40qdva-linux-5.15.189-dev/lib/modules/5.15.189/source/scripts/Makefile.build:289: /build/source/hid-ftec.o] Error 1
make[1]: *** [/nix/store/bayh2q8sd03vikp29500fsj67d40qdva-linux-5.15.189-dev/lib/modules/5.15.189/source/Makefile:1926: /build/source] Error 2
make[1]: Leaving directory '/nix/store/bayh2q8sd03vikp29500fsj67d40qdva-linux-5.15.189-dev/lib/modules/5.15.189/build'
make: *** [Makefile:8: default] Error 2</pre>

linuxPackages_5_15_hardened.hid-fanatecff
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
make[2]: *** [/nix/store/6lrk8wyj3dgn215v69nylc5389wd4mk6-linux-hardened-5.15.185-dev/lib/modules/5.15.185-hardened1/source/scripts/Makefile.build:289: /build/source/hid-ftec.o] Error 1
make[1]: *** [/nix/store/6lrk8wyj3dgn215v69nylc5389wd4mk6-linux-hardened-5.15.185-dev/lib/modules/5.15.185-hardened1/source/Makefile:1926: /build/source] Error 2
make[1]: Leaving directory '/nix/store/6lrk8wyj3dgn215v69nylc5389wd4mk6-linux-hardened-5.15.185-dev/lib/modules/5.15.185-hardened1/build'
make: *** [Makefile:8: default] Error 2</pre>

linuxKernel.packages.linux_5_4.hid-fanatecff
<pre>  440 |         struct ff_effect *effect; \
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
make[1]: Leaving directory '/nix/store/5kfwdvml0yjys299nxccq12v1w6azwhk-linux-5.4.296-dev/lib/modules/5.4.296/build'
make: *** [Makefile:8: default] Error 2</pre>

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 7 packages failed to build:

- linuxKernel.packages.linux_5_10.hid-fanatecff
- linuxPackages_5_10_hardened.hid-fanatecff (linuxKernel.packages.linux_5_10_hardened.hid-fanatecff)
- linuxKernel.packages.linux_5_15.hid-fanatecff
- linuxPackages_5_15_hardened.hid-fanatecff (linuxKernel.packages.linux_5_15_hardened.hid-fanatecff)
- linuxKernel.packages.linux_5_4.hid-fanatecff
- linuxPackages_latest-libre.hid-fanatecff (linuxKernel.packages.linux_latest_libre.hid-fanatecff)
- linuxPackages-libre.hid-fanatecff (linuxKernel.packages.linux_libre.hid-fanatecff)

  :white_check_mark: 8 packages built:

- linuxKernel.packages.linux_6_1.hid-fanatecff
- linuxPackages.hid-fanatecff (linuxKernel.packages.linux_6_12.hid-fanatecff)
- linuxPackages_hardened.hid-fanatecff (linuxPackages_6_12_hardened.hid-fanatecff)
- linuxKernel.packages.linux_6_15.hid-fanatecff
- linuxPackages_latest.hid-fanatecff (linuxKernel.packages.linux_6_16.hid-fanatecff)
- linuxPackages_6_1_hardened.hid-fanatecff (linuxKernel.packages.linux_6_1_hardened.hid-fanatecff)
- linuxKernel.packages.linux_6_6.hid-fanatecff
- linuxPackages_6_6_hardened.hid-fanatecff (linuxKernel.packages.linux_6_6_hardened.hid-fanatecff)

---

Error logs: `aarch64-linux`

linuxKernel.packages.linux_5_10.hid-fanatecff
<pre>  440 |         struct ff_effect *effect; \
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
make[3]: *** [/nix/store/47nrqigdj6412n28pifgdgg9smm7vy0d-linux-5.10.240-dev/lib/modules/5.10.240/source/scripts/Makefile.build:286: /build/source/hid-ftec.o] Error 1
make[2]: *** [/nix/store/47nrqigdj6412n28pifgdgg9smm7vy0d-linux-5.10.240-dev/lib/modules/5.10.240/source/Makefile:1851: /build/source] Error 2
make[1]: *** [/nix/store/47nrqigdj6412n28pifgdgg9smm7vy0d-linux-5.10.240-dev/lib/modules/5.10.240/source/Makefile:192: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/47nrqigdj6412n28pifgdgg9smm7vy0d-linux-5.10.240-dev/lib/modules/5.10.240/build'
make: *** [Makefile:8: default] Error 2</pre>

linuxPackages_5_10_hardened.hid-fanatecff
<pre>  440 |         struct ff_effect *effect; \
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
make[3]: *** [/nix/store/9iyl0j7k3mj2x89jc5zg1app7n6d1n2z-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/source/scripts/Makefile.build:286: /build/source/hid-ftec.o] Error 1
make[2]: *** [/nix/store/9iyl0j7k3mj2x89jc5zg1app7n6d1n2z-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/source/Makefile:1852: /build/source] Error 2
make[1]: *** [/nix/store/9iyl0j7k3mj2x89jc5zg1app7n6d1n2z-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/source/Makefile:192: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/9iyl0j7k3mj2x89jc5zg1app7n6d1n2z-linux-hardened-5.10.238-dev/lib/modules/5.10.238-hardened1/build'
make: *** [Makefile:8: default] Error 2</pre>

linuxKernel.packages.linux_5_15.hid-fanatecff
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
make[2]: *** [/nix/store/2xdc4l6gcl2gb6yikip6r5smn26r081f-linux-5.15.189-dev/lib/modules/5.15.189/source/scripts/Makefile.build:289: /build/source/hid-ftec.o] Error 1
make[1]: *** [/nix/store/2xdc4l6gcl2gb6yikip6r5smn26r081f-linux-5.15.189-dev/lib/modules/5.15.189/source/Makefile:1926: /build/source] Error 2
make[1]: Leaving directory '/nix/store/2xdc4l6gcl2gb6yikip6r5smn26r081f-linux-5.15.189-dev/lib/modules/5.15.189/build'
make: *** [Makefile:8: default] Error 2</pre>

linuxPackages_5_15_hardened.hid-fanatecff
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
make[2]: *** [/nix/store/av7qpi28x5rvqmyqcgsimiwy0jdcr77k-linux-hardened-5.15.185-dev/lib/modules/5.15.185-hardened1/source/scripts/Makefile.build:289: /build/source/hid-ftec.o] Error 1
make[1]: *** [/nix/store/av7qpi28x5rvqmyqcgsimiwy0jdcr77k-linux-hardened-5.15.185-dev/lib/modules/5.15.185-hardened1/source/Makefile:1926: /build/source] Error 2
make[1]: Leaving directory '/nix/store/av7qpi28x5rvqmyqcgsimiwy0jdcr77k-linux-hardened-5.15.185-dev/lib/modules/5.15.185-hardened1/build'
make: *** [Makefile:8: default] Error 2</pre>
