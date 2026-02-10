From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.evdi: 1.14.13 -> 1.14.14
Date: Tue, 10 Feb 2026 11:58:11 +0000
Message-ID: <488694.c3877158634@nixpkgs.nixlore.dev>
In-Reply-To: <488694@nixpkgs.nixlore.dev>
References: <488694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488694#issuecomment-3877158634
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488694`
Commit: [`447da73b874851936c3f89924f8ef04f37f4cb4b`](https://github.com/NixOS/nixpkgs/commit/447da73b874851936c3f89924f8ef04f37f4cb4b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/447da73b874851936c3f89924f8ef04f37f4cb4b..pull/488694/head))
Merge: [`d866f136c4c1247900867f6fe229250ca0053349`](https://github.com/NixOS/nixpkgs/commit/d866f136c4c1247900867f6fe229250ca0053349)

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/21822726813

---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- linuxKernel.packages.linux_5_10.evdi
- linuxKernel.packages.linux_5_15.evdi
- linuxKernel.packages.linux_6_1.evdi
- linuxKernel.packages.linux_6_12.evdi
- linuxKernel.packages.linux_hardened.evdi (linuxKernel.packages.linux_6_12_hardened.evdi)
- linuxPackages.evdi (linuxKernel.packages.linux_6_18.evdi)
- linuxPackages_latest.evdi (linuxKernel.packages.linux_6_19.evdi)
- linuxKernel.packages.linux_6_6.evdi
- linuxPackages_lqx.evdi (linuxKernel.packages.linux_lqx.evdi)
- linuxPackages_xanmod.evdi (linuxKernel.packages.linux_xanmod.evdi)
- linuxPackages_xanmod_latest.evdi (linuxKernel.packages.linux_xanmod_latest.evdi, linuxPackages_xanmod_stable.evdi)
- linuxPackages_zen.evdi (linuxKernel.packages.linux_zen.evdi)

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- linuxKernel.packages.linux_6_1.evdi
- linuxKernel.packages.linux_6_12.evdi
- linuxKernel.packages.linux_hardened.evdi (linuxKernel.packages.linux_6_12_hardened.evdi)
- linuxPackages.evdi (linuxKernel.packages.linux_6_18.evdi)
- linuxPackages_latest.evdi (linuxKernel.packages.linux_6_19.evdi)
- linuxKernel.packages.linux_6_6.evdi

  :white_check_mark: 2 packages built:

- linuxKernel.packages.linux_5_10.evdi
- linuxKernel.packages.linux_5_15.evdi

---

Error logs: `aarch64-linux`

linuxKernel.packages.linux_6_1.evdi
<pre>/nix/store/8mr3agmwh0cgyvljg5m6y4lk9wdbxh5k-linux-6.1.162-dev/lib/modules/6.1.162/source/include/linux/fb.h: In function &#x27;fb_be_math&#x27;:
/nix/store/8mr3agmwh0cgyvljg5m6y4lk9wdbxh5k-linux-6.1.162-dev/lib/modules/6.1.162/source/include/linux/fb.h:671:47: warning: unused parameter &#x27;info&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-parameter-Wunused-parameter8;;]
  671 | static inline bool fb_be_math(struct fb_info *info)
      |                               ~~~~~~~~~~~~~~~~^~~~
In file included from /nix/store/8mr3agmwh0cgyvljg5m6y4lk9wdbxh5k-linux-6.1.162-dev/lib/modules/6.1.162/source/include/linux/dma-resv.h:43,
                 from /nix/store/8mr3agmwh0cgyvljg5m6y4lk9wdbxh5k-linux-6.1.162-dev/lib/modules/6.1.162/source/include/drm/drm_gem.h:38,
                 from /build/source/module/evdi_drm_drv.h:37:
/nix/store/8mr3agmwh0cgyvljg5m6y4lk9wdbxh5k-linux-6.1.162-dev/lib/modules/6.1.162/source/include/linux/dma-fence.h: In function &#x27;dma_fence_end_signalling&#x27;:
/nix/store/8mr3agmwh0cgyvljg5m6y4lk9wdbxh5k-linux-6.1.162-dev/lib/modules/6.1.162/source/include/linux/dma-fence.h:366:50: warning: unused parameter &#x27;cookie&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-parameter-Wunused-parameter8;;]
  366 | static inline void dma_fence_end_signalling(bool cookie) {}
      |                                             ~~~~~^~~~~~
/nix/store/8mr3agmwh0cgyvljg5m6y4lk9wdbxh5k-linux-6.1.162-dev/lib/modules/6.1.162/source/include/linux/dma-resv.h: In function &#x27;dma_resv_reset_max_fences&#x27;:
/nix/store/8mr3agmwh0cgyvljg5m6y4lk9wdbxh5k-linux-6.1.162-dev/lib/modules/6.1.162/source/include/linux/dma-resv.h:317:63: warning: unused parameter &#x27;obj&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-parameter-Wunused-parameter8;;]
  317 | static inline void dma_resv_reset_max_fences(struct dma_resv *obj) {}
      |                                              ~~~~~~~~~~~~~~~~~^~~
make[2]: *** [/nix/store/8mr3agmwh0cgyvljg5m6y4lk9wdbxh5k-linux-6.1.162-dev/lib/modules/6.1.162/source/Makefile:2025: /build/source/module] Error 2
make[2]: Leaving directory &#x27;/nix/store/8mr3agmwh0cgyvljg5m6y4lk9wdbxh5k-linux-6.1.162-dev/lib/modules/6.1.162/build&#x27;
make[1]: *** [Makefile:83: module] Error 2
make[1]: Leaving directory &#x27;/build/source/module&#x27;
make: *** [Makefile:13: module] Error 2</pre>

linuxKernel.packages.linux_6_12.evdi
<pre>  344 |         if (sectors &gt;= bio_sectors(bio))
      |                     ^~
In file included from /nix/store/nl4izygbkgx8njc1l5hgj5nkz1lc3v1n-linux-6.12.69-dev/lib/modules/6.12.69/source/include/linux/swap.h:13:
/nix/store/nl4izygbkgx8njc1l5hgj5nkz1lc3v1n-linux-6.12.69-dev/lib/modules/6.12.69/source/include/linux/pagemap.h: In function &#x27;mapping_set_folio_order_range&#x27;:
/nix/store/nl4izygbkgx8njc1l5hgj5nkz1lc3v1n-linux-6.12.69-dev/lib/modules/6.12.69/source/include/linux/pagemap.h:415:17: warning: comparison of integer expressions of different signedness: &#x27;unsigned int&#x27; and &#x27;int&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-sign-compare-Wsign-compare8;;]
  415 |         if (min &gt; MAX_PAGECACHE_ORDER)
      |                 ^
/nix/store/nl4izygbkgx8njc1l5hgj5nkz1lc3v1n-linux-6.12.69-dev/lib/modules/6.12.69/source/include/linux/pagemap.h:418:17: warning: comparison of integer expressions of different signedness: &#x27;unsigned int&#x27; and &#x27;int&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-sign-compare-Wsign-compare8;;]
  418 |         if (max &gt; MAX_PAGECACHE_ORDER)
      |                 ^
/nix/store/nl4izygbkgx8njc1l5hgj5nkz1lc3v1n-linux-6.12.69-dev/lib/modules/6.12.69/source/include/linux/pagemap.h: In function &#x27;folio_contains&#x27;:
/nix/store/nl4izygbkgx8njc1l5hgj5nkz1lc3v1n-linux-6.12.69-dev/lib/modules/6.12.69/source/include/linux/pagemap.h:958:43: warning: comparison of integer expressions of different signedness: &#x27;long unsigned int&#x27; and &#x27;long int&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-sign-compare-Wsign-compare8;;]
  958 |         return index - folio_index(folio) &lt; folio_nr_pages(folio);
      |                                           ^
make[3]: *** [/nix/store/nl4izygbkgx8njc1l5hgj5nkz1lc3v1n-linux-6.12.69-dev/lib/modules/6.12.69/source/Makefile:1945: /build/source/module] Error 2
make[2]: *** [/nix/store/nl4izygbkgx8njc1l5hgj5nkz1lc3v1n-linux-6.12.69-dev/lib/modules/6.12.69/source/Makefile:224: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/nl4izygbkgx8njc1l5hgj5nkz1lc3v1n-linux-6.12.69-dev/lib/modules/6.12.69/build&#x27;
make[1]: *** [Makefile:83: module] Error 2
make[1]: Leaving directory &#x27;/build/source/module&#x27;
make: *** [Makefile:13: module] Error 2</pre>

linuxKernel.packages.linux_hardened.evdi
<pre>  344 |         if (sectors &gt;= bio_sectors(bio))
      |                     ^~
In file included from /nix/store/g46bmbdm15i3vs6vsq3wdcydfg3lic30-linux-hardened-6.12.66-dev/lib/modules/6.12.66-hardened1/source/include/linux/swap.h:13:
/nix/store/g46bmbdm15i3vs6vsq3wdcydfg3lic30-linux-hardened-6.12.66-dev/lib/modules/6.12.66-hardened1/source/include/linux/pagemap.h: In function &#x27;mapping_set_folio_order_range&#x27;:
/nix/store/g46bmbdm15i3vs6vsq3wdcydfg3lic30-linux-hardened-6.12.66-dev/lib/modules/6.12.66-hardened1/source/include/linux/pagemap.h:415:17: warning: comparison of integer expressions of different signedness: &#x27;unsigned int&#x27; and &#x27;int&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-sign-compare-Wsign-compare8;;]
  415 |         if (min &gt; MAX_PAGECACHE_ORDER)
      |                 ^
/nix/store/g46bmbdm15i3vs6vsq3wdcydfg3lic30-linux-hardened-6.12.66-dev/lib/modules/6.12.66-hardened1/source/include/linux/pagemap.h:418:17: warning: comparison of integer expressions of different signedness: &#x27;unsigned int&#x27; and &#x27;int&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-sign-compare-Wsign-compare8;;]
  418 |         if (max &gt; MAX_PAGECACHE_ORDER)
      |                 ^
/nix/store/g46bmbdm15i3vs6vsq3wdcydfg3lic30-linux-hardened-6.12.66-dev/lib/modules/6.12.66-hardened1/source/include/linux/pagemap.h: In function &#x27;folio_contains&#x27;:
/nix/store/g46bmbdm15i3vs6vsq3wdcydfg3lic30-linux-hardened-6.12.66-dev/lib/modules/6.12.66-hardened1/source/include/linux/pagemap.h:958:43: warning: comparison of integer expressions of different signedness: &#x27;long unsigned int&#x27; and &#x27;long int&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-sign-compare-Wsign-compare8;;]
  958 |         return index - folio_index(folio) &lt; folio_nr_pages(folio);
      |                                           ^
make[3]: *** [/nix/store/g46bmbdm15i3vs6vsq3wdcydfg3lic30-linux-hardened-6.12.66-dev/lib/modules/6.12.66-hardened1/source/Makefile:1945: /build/source/module] Error 2
make[2]: *** [/nix/store/g46bmbdm15i3vs6vsq3wdcydfg3lic30-linux-hardened-6.12.66-dev/lib/modules/6.12.66-hardened1/source/Makefile:224: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/g46bmbdm15i3vs6vsq3wdcydfg3lic30-linux-hardened-6.12.66-dev/lib/modules/6.12.66-hardened1/build&#x27;
make[1]: *** [Makefile:83: module] Error 2
make[1]: Leaving directory &#x27;/build/source/module&#x27;
make: *** [Makefile:13: module] Error 2</pre>

linuxPackages.evdi
<pre>/nix/store/7nnnsd0a302faydbiajx2x377big4vwx-linux-6.18.9-dev/lib/modules/6.18.9/source/include/linux/args.h:26:27: note: in expansion of macro &#x27;__CONCAT&#x27;
   26 | #define CONCATENATE(a, b) __CONCAT(a, b)
      |                           ^~~~~~~~
/nix/store/7nnnsd0a302faydbiajx2x377big4vwx-linux-6.18.9-dev/lib/modules/6.18.9/source/include/linux/string.h:149:9: note: in expansion of macro &#x27;CONCATENATE&#x27;
  149 |         CONCATENATE(__strscpy_pad, COUNT_ARGS(__VA_ARGS__))(dst, src, __VA_ARGS__)
      |         ^~~~~~~~~~~
/nix/store/7nnnsd0a302faydbiajx2x377big4vwx-linux-6.18.9-dev/lib/modules/6.18.9/source/include/linux/sched.h:1996:9: note: in expansion of macro &#x27;strscpy_pad&#x27;
 1996 |         strscpy_pad(buf, (tsk)-&gt;comm);                  \
      |         ^~~~~~~~~~~
evdi_debug.c:24:17: note: in expansion of macro &#x27;get_task_comm&#x27;
   24 |                 get_task_comm(process_comm, current-&gt;group_leader);
      |                 ^~~~~~~~~~~~~
make[4]: *** [/nix/store/7nnnsd0a302faydbiajx2x377big4vwx-linux-6.18.9-dev/lib/modules/6.18.9/source/Makefile:2011: .] Error 2
make[3]: *** [/nix/store/7nnnsd0a302faydbiajx2x377big4vwx-linux-6.18.9-dev/lib/modules/6.18.9/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory &#x27;/build/source/module&#x27;
make[2]: *** [/nix/store/7nnnsd0a302faydbiajx2x377big4vwx-linux-6.18.9-dev/lib/modules/6.18.9/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/7nnnsd0a302faydbiajx2x377big4vwx-linux-6.18.9-dev/lib/modules/6.18.9/build&#x27;
make[1]: *** [Makefile:83: module] Error 2
make[1]: Leaving directory &#x27;/build/source/module&#x27;
make: *** [Makefile:13: module] Error 2</pre>

linuxPackages_latest.evdi
<pre>/nix/store/vj262qcfakx6rs4g6xmgq4b7k3f3admw-linux-6.19-dev/lib/modules/6.19.0/source/include/linux/cleanup.h:282:18: note: in definition of macro &#x27;DEFINE_CLASS&#x27;
  282 | { _type _T = *p; _exit; }                                               \
      |                  ^~~~~
/nix/store/vj262qcfakx6rs4g6xmgq4b7k3f3admw-linux-6.19-dev/lib/modules/6.19.0/source/include/linux/cleanup.h:359:17: note: in expansion of macro &#x27;unlikely&#x27;
  359 |                 unlikely((_rc - 1) &gt;= -MAX_ERRNO - 1);             \
      |                 ^~~~~~~~
/nix/store/vj262qcfakx6rs4g6xmgq4b7k3f3admw-linux-6.19-dev/lib/modules/6.19.0/source/include/linux/cleanup.h:392:41: note: in expansion of macro &#x27;__GUARD_IS_ERR&#x27;
  392 |         DEFINE_CLASS(_name, _type, if (!__GUARD_IS_ERR(_T)) { _unlock; }, ({ _lock; _T; }), _type _T); \
      |                                         ^~~~~~~~~~~~~~
/nix/store/vj262qcfakx6rs4g6xmgq4b7k3f3admw-linux-6.19-dev/lib/modules/6.19.0/source/include/linux/pci.h:1985:1: note: in expansion of macro &#x27;DEFINE_GUARD&#x27;
 1985 | DEFINE_GUARD(pci_dev, struct pci_dev *, pci_dev_lock(_T), pci_dev_unlock(_T))
      | ^~~~~~~~~~~~
make[4]: *** [/nix/store/vj262qcfakx6rs4g6xmgq4b7k3f3admw-linux-6.19-dev/lib/modules/6.19.0/source/Makefile:2055: .] Error 2
make[3]: *** [/nix/store/vj262qcfakx6rs4g6xmgq4b7k3f3admw-linux-6.19-dev/lib/modules/6.19.0/source/Makefile:248: __sub-make] Error 2
make[3]: Leaving directory &#x27;/build/source/module&#x27;
make[2]: *** [/nix/store/vj262qcfakx6rs4g6xmgq4b7k3f3admw-linux-6.19-dev/lib/modules/6.19.0/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/vj262qcfakx6rs4g6xmgq4b7k3f3admw-linux-6.19-dev/lib/modules/6.19.0/build&#x27;
make[1]: *** [Makefile:83: module] Error 2
make[1]: Leaving directory &#x27;/build/source/module&#x27;
make: *** [Makefile:13: module] Error 2</pre>

linuxKernel.packages.linux_6_6.evdi
<pre>/nix/store/4dcb0k228yihhf1zyicck0c750rm29zr-linux-6.6.123-dev/lib/modules/6.6.123/source/include/asm-generic/fb.h:19:46: warning: unused parameter &#x27;file&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-parameter-Wunused-parameter8;;]
   19 | static inline void fb_pgprotect(struct file *file, struct vm_area_struct *vma,
      |                                 ~~~~~~~~~~~~~^~~~
/nix/store/4dcb0k228yihhf1zyicck0c750rm29zr-linux-6.6.123-dev/lib/modules/6.6.123/source/include/asm-generic/fb.h:20:47: warning: unused parameter &#x27;off&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-parameter-Wunused-parameter8;;]
   20 |                                 unsigned long off)
      |                                 ~~~~~~~~~~~~~~^~~
/nix/store/4dcb0k228yihhf1zyicck0c750rm29zr-linux-6.6.123-dev/lib/modules/6.6.123/source/include/asm-generic/fb.h: In function &#x27;fb_is_primary_device&#x27;:
/nix/store/4dcb0k228yihhf1zyicck0c750rm29zr-linux-6.6.123-dev/lib/modules/6.6.123/source/include/asm-generic/fb.h:28:56: warning: unused parameter &#x27;info&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-parameter-Wunused-parameter8;;]
   28 | static inline int fb_is_primary_device(struct fb_info *info)
      |                                        ~~~~~~~~~~~~~~~~^~~~
/nix/store/4dcb0k228yihhf1zyicck0c750rm29zr-linux-6.6.123-dev/lib/modules/6.6.123/source/include/linux/fb.h: In function &#x27;fb_be_math&#x27;:
/nix/store/4dcb0k228yihhf1zyicck0c750rm29zr-linux-6.6.123-dev/lib/modules/6.6.123/source/include/linux/fb.h:718:47: warning: unused parameter &#x27;info&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-parameter-Wunused-parameter8;;]
  718 | static inline bool fb_be_math(struct fb_info *info)
      |                               ~~~~~~~~~~~~~~~~^~~~
make[3]: *** [/nix/store/4dcb0k228yihhf1zyicck0c750rm29zr-linux-6.6.123-dev/lib/modules/6.6.123/source/Makefile:1924: /build/source/module] Error 2
make[2]: *** [/nix/store/4dcb0k228yihhf1zyicck0c750rm29zr-linux-6.6.123-dev/lib/modules/6.6.123/source/Makefile:234: __sub-make] Error 2
make[2]: Leaving directory &#x27;/nix/store/4dcb0k228yihhf1zyicck0c750rm29zr-linux-6.6.123-dev/lib/modules/6.6.123/build&#x27;
make[1]: *** [Makefile:83: module] Error 2
make[1]: Leaving directory &#x27;/build/source/module&#x27;
make: *** [Makefile:13: module] Error 2</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
