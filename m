From: "FirelightFlagboy" <FirelightFlagboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.rtl8189es: install module through modules_install
Date: Fri, 13 Nov 2026 18:29:30 +0000
Message-ID: <587792.c6861561013@nixpkgs.nixlore.dev>
In-Reply-To: <587792@nixpkgs.nixlore.dev>
References: <587792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587792#issuecomment-6861561013
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587792 --additional-package linuxPackages.rtl8189fs`
Commit: `367f26e411b78e8e55344899e3d853d7b8499102`

---
### `x86_64-linux`

  ❌ 8 packages failed to build:

- linuxKernel.packages.linux_6_12.rtl8189es
- linuxPackages_zen.rtl8189es (linuxKernel.packages.linux_zen.rtl8189es)
- linuxPackages_latest.rtl8189fs (linuxKernel.packages.linux_7_3.rtl8189fs)
- linuxPackages_zen.rtl8189fs (linuxKernel.packages.linux_zen.rtl8189fs)
- linuxKernel.packages.linux_6_12.rtl8189fs
- linuxPackages_xanmod_latest.rtl8189es (linuxKernel.packages.linux_xanmod_latest.rtl8189es, linuxPackages_xanmod_stable.rtl8189es)
- linuxPackages_latest.rtl8189es (linuxKernel.packages.linux_7_3.rtl8189es)
- linuxPackages_xanmod_stable.rtl8189fs (linuxKernel.packages.linux_xanmod_latest.rtl8189fs, linuxPackages_xanmod_latest.rtl8189fs)

  ✅ 8 packages built:

- linuxKernel.packages.linux_6_1.rtl8189es
- linuxPackages.rtl8189es (linuxKernel.packages.linux_6_18.rtl8189es)
- linuxPackages.rtl8189fs (linuxKernel.packages.linux_6_18.rtl8189fs)
- linuxKernel.packages.linux_6_1.rtl8189fs
- linuxPackages_xanmod.rtl8189es (linuxKernel.packages.linux_xanmod.rtl8189es)
- linuxPackages_xanmod.rtl8189fs (linuxKernel.packages.linux_xanmod.rtl8189fs)
- linuxKernel.packages.linux_6_6.rtl8189es
- linuxKernel.packages.linux_6_6.rtl8189fs

---

Error logs: `x86_64-linux`

linuxKernel.packages.linux_6_12.rtl8189es
<pre>      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/hal/hal_com_phycfg.c:4473:1: warning: no previous prototype for &#x27;phy_DecryptBBPgParaFile&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
 4473 | phy_DecryptBBPgParaFile(
      | ^~~~~~~~~~~~~~~~~~~~~~~
/build/source/hal/hal_com_phycfg.c:4515:1: warning: no previous prototype for &#x27;phy_ParseBBPgParaFile&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
 4515 | phy_ParseBBPgParaFile(
      | ^~~~~~~~~~~~~~~~~~~~~
/build/source/hal/hal_com_phycfg.c:4947:1: warning: no previous prototype for &#x27;initDeltaSwingIndexTables&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
 4947 | initDeltaSwingIndexTables(
      | ^~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/hal/hal_com_phycfg.c:5668:4: warning: no previous prototype for &#x27;phy_get_txpwr_user_target&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
 5668 | s8 phy_get_txpwr_user_target(_adapter *adapter, struct hal_spec_t *hal_spec, u8 ntx_idx)
      |    ^~~~~~~~~~~~~~~~~~~~~~~~~
/build/source/hal/hal_com_phycfg.c:5688:4: warning: no previous prototype for &#x27;phy_get_txpwr_user_lmt&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
 5688 | s8 phy_get_txpwr_user_lmt(_adapter *adapter, struct hal_spec_t *hal_spec, u8 ntx_idx)
      |    ^~~~~~~~~~~~~~~~~~~~~~
make[2]: *** [/nix/store/30hzkz6xnpwcym0ahw9a769mrxanm0m1-linux-6.12.117-dev/lib/modules/6.12.117/source/Makefile:1983: /build/source] Error 2
make[1]: *** [/nix/store/30hzkz6xnpwcym0ahw9a769mrxanm0m1-linux-6.12.117-dev/lib/modules/6.12.117/source/Makefile:224: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/30hzkz6xnpwcym0ahw9a769mrxanm0m1-linux-6.12.117-dev/lib/modules/6.12.117/build&#x27;
make: *** [Makefile:2292: modules] Error 2</pre>

linuxPackages_zen.rtl8189es
<pre>  140 | void sreset_restore_network_station(_adapter *padapter)
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
core/rtw_sreset.c:200:6: warning: no previous prototype for &#x27;sreset_restore_network_status&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
  200 | void sreset_restore_network_status(_adapter *padapter)
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
core/rtw_odm.c:67:6: warning: no previous prototype for &#x27;rtw_odm_adaptivity_ver_msg&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
   67 | void rtw_odm_adaptivity_ver_msg(void *sel, _adapter *adapter)
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~
core/rtw_odm.c:75:6: warning: no previous prototype for &#x27;rtw_odm_adaptivity_en_msg&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
   75 | void rtw_odm_adaptivity_en_msg(void *sel, _adapter *adapter)
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~
core/rtw_odm.c:92:6: warning: no previous prototype for &#x27;rtw_odm_adaptivity_mode_msg&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
   92 | void rtw_odm_adaptivity_mode_msg(void *sel, _adapter *adapter)
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~
make[3]: *** [/nix/store/3wdaf6202mch2d96w0f7ff4rg0qpnfbs-linux-zen-7.3.4-dev/lib/modules/7.3.4-zen2/source/Makefile:2232: .] Error 2
make[2]: *** [/nix/store/3wdaf6202mch2d96w0f7ff4rg0qpnfbs-linux-zen-7.3.4-dev/lib/modules/7.3.4-zen2/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/3wdaf6202mch2d96w0f7ff4rg0qpnfbs-linux-zen-7.3.4-dev/lib/modules/7.3.4-zen2/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/3wdaf6202mch2d96w0f7ff4rg0qpnfbs-linux-zen-7.3.4-dev/lib/modules/7.3.4-zen2/build&#x27;
make: *** [Makefile:2292: modules] Error 2</pre>

linuxPackages_latest.rtl8189fs
<pre>  951 | void efuse_PostUpdateAction(
      |      ^~~~~~~~~~~~~~~~~~~~~~
core/rtw_odm.c:67:6: warning: no previous prototype for &#x27;rtw_odm_adaptivity_ver_msg&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
   67 | void rtw_odm_adaptivity_ver_msg(void *sel, _adapter *adapter)
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~
core/rtw_odm.c:75:6: warning: no previous prototype for &#x27;rtw_odm_adaptivity_en_msg&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
   75 | void rtw_odm_adaptivity_en_msg(void *sel, _adapter *adapter)
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~
core/rtw_odm.c:92:6: warning: no previous prototype for &#x27;rtw_odm_adaptivity_mode_msg&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
   92 | void rtw_odm_adaptivity_mode_msg(void *sel, _adapter *adapter)
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~
core/efuse/rtw_efuse.c:2402:1: warning: no previous prototype for &#x27;Efuse_PgPacketWrite_BT&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
 2402 | Efuse_PgPacketWrite_BT(PADAPTER pAdapter,
      | ^~~~~~~~~~~~~~~~~~~~~~
make[3]: *** [/nix/store/ab1lk2mn87zinp5z9czj222p7sqydg11-linux-7.3.4-dev/lib/modules/7.3.4/source/Makefile:2229: .] Error 2
make[2]: *** [/nix/store/ab1lk2mn87zinp5z9czj222p7sqydg11-linux-7.3.4-dev/lib/modules/7.3.4/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/ab1lk2mn87zinp5z9czj222p7sqydg11-linux-7.3.4-dev/lib/modules/7.3.4/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/ab1lk2mn87zinp5z9czj222p7sqydg11-linux-7.3.4-dev/lib/modules/7.3.4/build&#x27;
make: *** [Makefile:2299: modules] Error 2</pre>

linuxPackages_zen.rtl8189fs
<pre>   96 | u8 rtw_sdio_read_cmd52(struct dvobj_priv *d, u32 addr, void *buf, size_t len)
      |    ^~~~~~~~~~~~~~~~~~~
core/rtw_sdio.c:101:4: warning: no previous prototype for &#x27;rtw_sdio_read_cmd53&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
  101 | u8 rtw_sdio_read_cmd53(struct dvobj_priv *d, u32 addr, void *buf, size_t len)
      |    ^~~~~~~~~~~~~~~~~~~
core/rtw_sdio.c:106:4: warning: no previous prototype for &#x27;rtw_sdio_write_cmd52&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
  106 | u8 rtw_sdio_write_cmd52(struct dvobj_priv *d, u32 addr, void *buf, size_t len)
      |    ^~~~~~~~~~~~~~~~~~~~
core/rtw_sdio.c:111:4: warning: no previous prototype for &#x27;rtw_sdio_write_cmd53&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
  111 | u8 rtw_sdio_write_cmd53(struct dvobj_priv *d, u32 addr, void *buf, size_t len)
      |    ^~~~~~~~~~~~~~~~~~~~
core/rtw_sdio.c:116:4: warning: no previous prototype for &#x27;rtw_sdio_f0_read&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
  116 | u8 rtw_sdio_f0_read(struct dvobj_priv *d, u32 addr, void *buf, size_t len)
      |    ^~~~~~~~~~~~~~~~
make[3]: *** [/nix/store/3wdaf6202mch2d96w0f7ff4rg0qpnfbs-linux-zen-7.3.4-dev/lib/modules/7.3.4-zen2/source/Makefile:2232: .] Error 2
make[2]: *** [/nix/store/3wdaf6202mch2d96w0f7ff4rg0qpnfbs-linux-zen-7.3.4-dev/lib/modules/7.3.4-zen2/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/3wdaf6202mch2d96w0f7ff4rg0qpnfbs-linux-zen-7.3.4-dev/lib/modules/7.3.4-zen2/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/3wdaf6202mch2d96w0f7ff4rg0qpnfbs-linux-zen-7.3.4-dev/lib/modules/7.3.4-zen2/build&#x27;
make: *** [Makefile:2299: modules] Error 2</pre>

linuxKernel.packages.linux_6_12.rtl8189fs
<pre>      |      ^~~~~~~~~~~~~~
/build/source/hal/hal_dm.c:300:6: warning: no previous prototype for &#x27;rtw_phydm_ops_func_init&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
  300 | void rtw_phydm_ops_func_init(struct dm_struct *p_phydm)
      |      ^~~~~~~~~~~~~~~~~~~~~~~
/build/source/hal/hal_mp.c:60:4: warning: no previous prototype for &#x27;MgntQuery_NssTxRate&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
   60 | u8 MgntQuery_NssTxRate(u16 Rate)
      |    ^~~~~~~~~~~~~~~~~~~
/build/source/hal/hal_mp.c:372:6: warning: no previous prototype for &#x27;mpt_SetTxPower_Old&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
  372 | void mpt_SetTxPower_Old(PADAPTER pAdapter, MPT_TXPWR_DEF Rate, u8 *pTxPower)
      |      ^~~~~~~~~~~~~~~~~~
/build/source/hal/hal_mp.c:431:1: warning: no previous prototype for &#x27;mpt_SetTxPower&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
  431 | mpt_SetTxPower(
      | ^~~~~~~~~~~~~~
/build/source/hal/hal_mp.c:1286:6: warning: no previous prototype for &#x27;mpt_SetRFPath_819X&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
 1286 | void mpt_SetRFPath_819X(PADAPTER        pAdapter)
      |      ^~~~~~~~~~~~~~~~~~
make[2]: *** [/nix/store/30hzkz6xnpwcym0ahw9a769mrxanm0m1-linux-6.12.117-dev/lib/modules/6.12.117/source/Makefile:1983: /build/source] Error 2
make[1]: *** [/nix/store/30hzkz6xnpwcym0ahw9a769mrxanm0m1-linux-6.12.117-dev/lib/modules/6.12.117/source/Makefile:224: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/30hzkz6xnpwcym0ahw9a769mrxanm0m1-linux-6.12.117-dev/lib/modules/6.12.117/build&#x27;
make: *** [Makefile:2299: modules] Error 2</pre>

linuxPackages_xanmod_latest.rtl8189es
<pre>   92 | void rtw_odm_adaptivity_mode_msg(void *sel, _adapter *adapter)
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~
core/efuse/rtw_efuse.c:59:9: warning: no previous prototype for &#x27;efuse_IsBT_Masked&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
   59 | BOOLEAN efuse_IsBT_Masked(PADAPTER pAdapter, u16 Offset)
      |         ^~~~~~~~~~~~~~~~~
core/efuse/rtw_efuse.c:920:6: warning: no previous prototype for &#x27;efuse_PreUpdateAction&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
  920 | void efuse_PreUpdateAction(
      |      ^~~~~~~~~~~~~~~~~~~~~
core/efuse/rtw_efuse.c:949:6: warning: no previous prototype for &#x27;efuse_PostUpdateAction&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
  949 | void efuse_PostUpdateAction(
      |      ^~~~~~~~~~~~~~~~~~~~~~
core/efuse/rtw_efuse.c:2417:1: warning: no previous prototype for &#x27;Efuse_PgPacketWrite_BT&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
 2417 | Efuse_PgPacketWrite_BT(PADAPTER pAdapter,
      | ^~~~~~~~~~~~~~~~~~~~~~
make[3]: *** [/nix/store/5apdbcz9dzwb6wn3vb8wcp1cwy0468ag-linux-xanmod-7.3.4-dev/lib/modules/7.3.4-xanmod1/source/Makefile:2242: .] Error 2
make[2]: *** [/nix/store/5apdbcz9dzwb6wn3vb8wcp1cwy0468ag-linux-xanmod-7.3.4-dev/lib/modules/7.3.4-xanmod1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/5apdbcz9dzwb6wn3vb8wcp1cwy0468ag-linux-xanmod-7.3.4-dev/lib/modules/7.3.4-xanmod1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/5apdbcz9dzwb6wn3vb8wcp1cwy0468ag-linux-xanmod-7.3.4-dev/lib/modules/7.3.4-xanmod1/build&#x27;
make: *** [Makefile:2292: modules] Error 2</pre>

linuxPackages_latest.rtl8189es
<pre>core/rtw_sreset.c:200:6: warning: no previous prototype for &#x27;sreset_restore_network_status&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
  200 | void sreset_restore_network_status(_adapter *padapter)
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make[4]: *** [/nix/store/ab1lk2mn87zinp5z9czj222p7sqydg11-linux-7.3.4-dev/lib/modules/7.3.4/source/scripts/Makefile.build:290: core/rtw_br_ext.o] Error 1
make[4]: *** Waiting for unfinished jobs....
core/rtw_odm.c:67:6: warning: no previous prototype for &#x27;rtw_odm_adaptivity_ver_msg&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
   67 | void rtw_odm_adaptivity_ver_msg(void *sel, _adapter *adapter)
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~
core/rtw_odm.c:75:6: warning: no previous prototype for &#x27;rtw_odm_adaptivity_en_msg&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
   75 | void rtw_odm_adaptivity_en_msg(void *sel, _adapter *adapter)
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~
core/rtw_odm.c:92:6: warning: no previous prototype for &#x27;rtw_odm_adaptivity_mode_msg&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
   92 | void rtw_odm_adaptivity_mode_msg(void *sel, _adapter *adapter)
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~
make[3]: *** [/nix/store/ab1lk2mn87zinp5z9czj222p7sqydg11-linux-7.3.4-dev/lib/modules/7.3.4/source/Makefile:2229: .] Error 2
make[2]: *** [/nix/store/ab1lk2mn87zinp5z9czj222p7sqydg11-linux-7.3.4-dev/lib/modules/7.3.4/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/ab1lk2mn87zinp5z9czj222p7sqydg11-linux-7.3.4-dev/lib/modules/7.3.4/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/ab1lk2mn87zinp5z9czj222p7sqydg11-linux-7.3.4-dev/lib/modules/7.3.4/build&#x27;
make: *** [Makefile:2292: modules] Error 2</pre>

linuxPackages_xanmod_stable.rtl8189fs
<pre>      |     ^~~~~~~~~~~~~~
os_dep/linux/os_intfs.c:4072:5: warning: no previous prototype for &#x27;pm_netdev_close&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
 4072 | int pm_netdev_close(struct net_device *pnetdev, u8 bnormal)
      |     ^~~~~~~~~~~~~~~
os_dep/linux/os_intfs.c:4765:5: warning: no previous prototype for &#x27;rtw_suspend_normal&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
 4765 | int rtw_suspend_normal(_adapter *padapter)
      |     ^~~~~~~~~~~~~~~~~~
os_dep/linux/os_intfs.c:5175:6: warning: no previous prototype for &#x27;rtw_mi_resume_process_normal&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
 5175 | void rtw_mi_resume_process_normal(_adapter *padapter)
      |      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
os_dep/linux/os_intfs.c:5204:5: warning: no previous prototype for &#x27;rtw_resume_process_normal&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wmissing-prototypes-Wmissing-prototypes8;;]
 5204 | int rtw_resume_process_normal(_adapter *padapter)
      |     ^~~~~~~~~~~~~~~~~~~~~~~~~
make[4]: *** [/nix/store/5apdbcz9dzwb6wn3vb8wcp1cwy0468ag-linux-xanmod-7.3.4-dev/lib/modules/7.3.4-xanmod1/source/scripts/Makefile.build:290: os_dep/linux/os_intfs.o] Error 1
make[3]: *** [/nix/store/5apdbcz9dzwb6wn3vb8wcp1cwy0468ag-linux-xanmod-7.3.4-dev/lib/modules/7.3.4-xanmod1/source/Makefile:2242: .] Error 2
make[2]: *** [/nix/store/5apdbcz9dzwb6wn3vb8wcp1cwy0468ag-linux-xanmod-7.3.4-dev/lib/modules/7.3.4-xanmod1/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/5apdbcz9dzwb6wn3vb8wcp1cwy0468ag-linux-xanmod-7.3.4-dev/lib/modules/7.3.4-xanmod1/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/5apdbcz9dzwb6wn3vb8wcp1cwy0468ag-linux-xanmod-7.3.4-dev/lib/modules/7.3.4-xanmod1/build&#x27;
make: *** [Makefile:2299: modules] Error 2</pre>
