From: "claymorwan" <claymorwan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rtl88x2bu: unstable-2025-12-04 -> unstable-2026-08-18
Date: Tue, 18 Aug 2026 00:19:26 +0000
Message-ID: <553743.c5321838878@nixpkgs.nixlore.dev>
In-Reply-To: <553743@nixpkgs.nixlore.dev>
References: <553743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553743#issuecomment-5321838878
X-GitHub-Login: claymorwan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 553743`
Commit: `fec8499e39e1e068db408921713ce96cda622436`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- linuxPackages_latest.rtl88x2bu (linuxKernel.packages.linux_7_2.rtl88x2bu)

  :white_check_mark: 9 packages built:

- linuxKernel.packages.linux_5_15.rtl88x2bu
- linuxKernel.packages.linux_6_1.rtl88x2bu
- linuxKernel.packages.linux_6_12.rtl88x2bu
- linuxPackages.rtl88x2bu (linuxKernel.packages.linux_6_18.rtl88x2bu)
- linuxKernel.packages.linux_6_6.rtl88x2bu
- linuxKernel.packages.linux_7_1.rtl88x2bu
- linuxPackages_xanmod.rtl88x2bu (linuxKernel.packages.linux_xanmod.rtl88x2bu)
- linuxPackages_xanmod_latest.rtl88x2bu (linuxKernel.packages.linux_xanmod_latest.rtl88x2bu, linuxPackages_xanmod_stable.rtl88x2bu)
- linuxPackages_zen.rtl88x2bu (linuxKernel.packages.linux_zen.rtl88x2bu)

---

linuxPackages_latest.rtl88x2bu
<pre>10678 |         .remain_on_channel = cfg80211_rtw_remain_on_channel,
      |                              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
os_dep/linux/ioctl_cfg80211.c:10678:30: note: (near initialization for &#x27;rtw_cfg80211_ops.remain_on_channel&#x27;)
os_dep/linux/ioctl_cfg80211.c:7667:12: note: &#x27;cfg80211_rtw_remain_on_channel&#x27; declared here
 7667 | static s32 cfg80211_rtw_remain_on_channel(struct wiphy *wiphy,
      |            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
os_dep/linux/ioctl_cfg80211.c: In function &#x27;rtw_get_chbwoff_from_cfg80211_chan_def&#x27;:
os_dep/linux/ioctl_cfg80211.c:7008:21: warning: this statement may fall through [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wimplicit-fallthrough-Wimplicit-fallthrough=8;;]
 7008 |                 *ht = 0;
      |                 ~~~~^~~
os_dep/linux/ioctl_cfg80211.c:7010:9: note: here
 7010 |         case NL80211_CHAN_WIDTH_20:
      |         ^~~~
make[4]: *** [/nix/store/azf5l25z6shjav7w7d3mkdba4wzgknl2-linux-7.2-dev/lib/modules/7.2.0/source/scripts/Makefile.build:289: os_dep/linux/ioctl_cfg80211.o] Error 1
make[3]: *** [/nix/store/azf5l25z6shjav7w7d3mkdba4wzgknl2-linux-7.2-dev/lib/modules/7.2.0/source/Makefile:2187: .] Error 2
make[2]: *** [/nix/store/azf5l25z6shjav7w7d3mkdba4wzgknl2-linux-7.2-dev/lib/modules/7.2.0/source/Makefile:248: __sub-make] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [/nix/store/azf5l25z6shjav7w7d3mkdba4wzgknl2-linux-7.2-dev/lib/modules/7.2.0/source/Makefile:248: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/azf5l25z6shjav7w7d3mkdba4wzgknl2-linux-7.2-dev/lib/modules/7.2.0/build&#x27;
make: *** [Makefile:2470: modules] Error 2</pre>
