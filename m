From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.rtl8188eus-aircrack: switch to gglluukk's fork
Date: Tue, 16 Jun 2026 09:49:33 +0000
Message-ID: <521901.c4717174816@nixpkgs.nixlore.dev>
In-Reply-To: <521901@nixpkgs.nixlore.dev>
References: <521901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521901#issuecomment-4717174816
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521901`
Commit: [`054f85b74ff4041dcb1347b2865415097fc8ab7e`](https://github.com/NixOS/nixpkgs/commit/054f85b74ff4041dcb1347b2865415097fc8ab7e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/054f85b74ff4041dcb1347b2865415097fc8ab7e..pull/521901/head))
Merge: [`73e028aea9bcc7306f00e2283a18f00d99fa2f42`](https://github.com/NixOS/nixpkgs/commit/73e028aea9bcc7306f00e2283a18f00d99fa2f42)

Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/27608455168

---
### `x86_64-linux`

  :x: 1 package failed to build:

- linuxPackages_latest.rtl8188eus-aircrack

  :white_check_mark: 10 packages built:

- linuxKernel.packages.linux_5_10.rtl8188eus-aircrack
- linuxKernel.packages.linux_5_15.rtl8188eus-aircrack
- linuxKernel.packages.linux_6_1.rtl8188eus-aircrack
- linuxKernel.packages.linux_6_12.rtl8188eus-aircrack
- linuxPackages.rtl8188eus-aircrack (linuxKernel.packages.linux_6_18.rtl8188eus-aircrack)
- linuxKernel.packages.linux_6_6.rtl8188eus-aircrack
- linuxKernel.packages.linux_7_0.rtl8188eus-aircrack
- linuxPackages_xanmod.rtl8188eus-aircrack (linuxKernel.packages.linux_xanmod.rtl8188eus-aircrack)
- linuxPackages_xanmod_latest.rtl8188eus-aircrack (linuxKernel.packages.linux_xanmod_latest.rtl8188eus-aircrack, linuxPackages_xanmod_stable.rtl8188eus-aircrack)
- linuxPackages_zen.rtl8188eus-aircrack (linuxKernel.packages.linux_zen.rtl8188eus-aircrack)

---

linuxPackages_latest.rtl8188eus-aircrack
<pre>      |                                         ^~~~~~
core/rtw_br_ext.c:1241:62: error: &#x27;struct pppoe_tag&#x27; has no member named &#x27;tag_data&#x27;
 1241 |                                         memcpy(skb-&gt;data, tag-&gt;tag_data + MAGIC_CODE_LEN, ETH_ALEN);
      |                                                              ^~
/nix/store/v9pv0zhn07dhd179wxx3vcj1h11jp5i0-linux-7.1-dev/lib/modules/7.1.0/source/include/linux/fortify-string.h:643:30: note: in definition of macro &#x27;__fortify_memcpy_chk&#x27;
  643 |         __underlying_##op(p, q, __copy_size);                           \
      |                              ^
core/rtw_br_ext.c:1241:41: note: in expansion of macro &#x27;memcpy&#x27;
 1241 |                                         memcpy(skb-&gt;data, tag-&gt;tag_data + MAGIC_CODE_LEN, ETH_ALEN);
      |                                         ^~~~~~
At top level:
cc1: note: unrecognized command-line option &#x27;-Wno-sometimes-uninitialized&#x27; may have been intended to silence earlier diagnostics
make[4]: *** [/nix/store/v9pv0zhn07dhd179wxx3vcj1h11jp5i0-linux-7.1-dev/lib/modules/7.1.0/source/scripts/Makefile.build:289: core/rtw_br_ext.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/v9pv0zhn07dhd179wxx3vcj1h11jp5i0-linux-7.1-dev/lib/modules/7.1.0/source/Makefile:2144: .] Error 2
make[2]: *** [/nix/store/v9pv0zhn07dhd179wxx3vcj1h11jp5i0-linux-7.1-dev/lib/modules/7.1.0/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/v9pv0zhn07dhd179wxx3vcj1h11jp5i0-linux-7.1-dev/lib/modules/7.1.0/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/v9pv0zhn07dhd179wxx3vcj1h11jp5i0-linux-7.1-dev/lib/modules/7.1.0/build&#x27;
make: *** [Makefile:2075: modules] Error 2</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- linuxPackages_latest.rtl8188eus-aircrack

  :white_check_mark: 7 packages built:

- linuxKernel.packages.linux_5_10.rtl8188eus-aircrack
- linuxKernel.packages.linux_5_15.rtl8188eus-aircrack
- linuxKernel.packages.linux_6_1.rtl8188eus-aircrack
- linuxKernel.packages.linux_6_12.rtl8188eus-aircrack
- linuxPackages.rtl8188eus-aircrack (linuxKernel.packages.linux_6_18.rtl8188eus-aircrack)
- linuxKernel.packages.linux_6_6.rtl8188eus-aircrack
- linuxKernel.packages.linux_7_0.rtl8188eus-aircrack

---

linuxPackages_latest.rtl8188eus-aircrack
<pre>      |                                         ^~~~~~
core/rtw_br_ext.c:1241:62: error: &#x27;struct pppoe_tag&#x27; has no member named &#x27;tag_data&#x27;
 1241 |                                         memcpy(skb-&gt;data, tag-&gt;tag_data + MAGIC_CODE_LEN, ETH_ALEN);
      |                                                              ^~
/nix/store/1fqljvsxw71qvmx7fkcrfnmyi4cd2rlj-linux-7.1-dev/lib/modules/7.1.0/source/include/linux/fortify-string.h:643:30: note: in definition of macro &#x27;__fortify_memcpy_chk&#x27;
  643 |         __underlying_##op(p, q, __copy_size);                           \
      |                              ^
core/rtw_br_ext.c:1241:41: note: in expansion of macro &#x27;memcpy&#x27;
 1241 |                                         memcpy(skb-&gt;data, tag-&gt;tag_data + MAGIC_CODE_LEN, ETH_ALEN);
      |                                         ^~~~~~
At top level:
cc1: note: unrecognized command-line option &#x27;-Wno-sometimes-uninitialized&#x27; may have been intended to silence earlier diagnostics
make[4]: *** [/nix/store/1fqljvsxw71qvmx7fkcrfnmyi4cd2rlj-linux-7.1-dev/lib/modules/7.1.0/source/scripts/Makefile.build:289: core/rtw_br_ext.o] Error 1
make[4]: *** Waiting for unfinished jobs....
make[3]: *** [/nix/store/1fqljvsxw71qvmx7fkcrfnmyi4cd2rlj-linux-7.1-dev/lib/modules/7.1.0/source/Makefile:2144: .] Error 2
make[2]: *** [/nix/store/1fqljvsxw71qvmx7fkcrfnmyi4cd2rlj-linux-7.1-dev/lib/modules/7.1.0/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/1fqljvsxw71qvmx7fkcrfnmyi4cd2rlj-linux-7.1-dev/lib/modules/7.1.0/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/1fqljvsxw71qvmx7fkcrfnmyi4cd2rlj-linux-7.1-dev/lib/modules/7.1.0/build&#x27;
make: *** [Makefile:2075: modules] Error 2</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
