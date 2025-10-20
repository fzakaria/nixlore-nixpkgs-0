From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "stdenv: pURL implementation (#421125)"
Date: Mon, 20 Oct 2025 09:00:10 +0000
Message-ID: <453322.c3421136034@nixpkgs.nixlore.dev>
In-Reply-To: <453322@nixpkgs.nixlore.dev>
References: <453322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453322#issuecomment-3421136034
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With a simple script, it got the following, which have non-evaluating src:

  List of non-evaluating src
```logs
trace: ** cplex
trace: ** dyalog
trace: ** elasticsearchPlugins.analysis-lemmagen
trace: ** input-fonts
trace: ** joypixels
trace: ** libreoffice-bin
trace: ** linuxKernel.packages.linux_5_10.nvidia_dc
trace: ** linuxKernel.packages.linux_5_10.nvidia_dc_535
trace: ** linuxKernel.packages.linux_5_10.nvidia_dc_565
trace: ** linuxKernel.packages.linux_5_10.nvidia_x11_legacy340
trace: ** linuxKernel.packages.linux_5_10.nvidia_x11_legacy390
trace: ** linuxKernel.packages.linux_5_10.nvidia_x11_legacy470
trace: ** linuxKernel.packages.linux_5_15.nvidia_dc
trace: ** linuxKernel.packages.linux_5_15.nvidia_dc_535
trace: ** linuxKernel.packages.linux_5_15.nvidia_dc_565
trace: ** linuxKernel.packages.linux_5_15.nvidia_x11_legacy340
trace: ** linuxKernel.packages.linux_5_15.nvidia_x11_legacy390
trace: ** linuxKernel.packages.linux_5_15.nvidia_x11_legacy470
trace: ** linuxKernel.packages.linux_5_4.nvidia_dc
trace: ** linuxKernel.packages.linux_5_4.nvidia_dc_535
trace: ** linuxKernel.packages.linux_5_4.nvidia_dc_565
trace: ** linuxKernel.packages.linux_5_4.nvidia_x11_legacy340
trace: ** linuxKernel.packages.linux_5_4.nvidia_x11_legacy390
trace: ** linuxKernel.packages.linux_5_4.nvidia_x11_legacy470
trace: ** linuxKernel.packages.linux_6_1.nvidia_dc
trace: ** linuxKernel.packages.linux_6_1.nvidia_dc_535
trace: ** linuxKernel.packages.linux_6_1.nvidia_dc_565
trace: ** linuxKernel.packages.linux_6_1.nvidia_x11_legacy340
trace: ** linuxKernel.packages.linux_6_1.nvidia_x11_legacy390
trace: ** linuxKernel.packages.linux_6_1.nvidia_x11_legacy470
trace: ** linuxKernel.packages.linux_6_12.nvidia_dc
trace: ** linuxKernel.packages.linux_6_12.nvidia_dc_535
trace: ** linuxKernel.packages.linux_6_12.nvidia_dc_565
trace: ** linuxKernel.packages.linux_6_12.nvidia_x11_legacy340
trace: ** linuxKernel.packages.linux_6_12.nvidia_x11_legacy390
trace: ** linuxKernel.packages.linux_6_12.nvidia_x11_legacy470
trace: ** linuxKernel.packages.linux_6_12_hardened.nvidia_dc
trace: ** linuxKernel.packages.linux_6_12_hardened.nvidia_dc_535
trace: ** linuxKernel.packages.linux_6_12_hardened.nvidia_dc_565
trace: ** linuxKernel.packages.linux_6_12_hardened.nvidia_x11_legacy340
trace: ** linuxKernel.packages.linux_6_12_hardened.nvidia_x11_legacy390
trace: ** linuxKernel.packages.linux_6_12_hardened.nvidia_x11_legacy470
trace: ** linuxKernel.packages.linux_6_16.nvidia_dc
trace: ** linuxKernel.packages.linux_6_16.nvidia_dc_535
trace: ** linuxKernel.packages.linux_6_16.nvidia_dc_565
trace: ** linuxKernel.packages.linux_6_16.nvidia_x11_legacy340
trace: ** linuxKernel.packages.linux_6_16.nvidia_x11_legacy390
trace: ** linuxKernel.packages.linux_6_16.nvidia_x11_legacy470
trace: ** linuxKernel.packages.linux_6_17.nvidia_dc
trace: ** linuxKernel.packages.linux_6_17.nvidia_dc_535
trace: ** linuxKernel.packages.linux_6_17.nvidia_dc_565
trace: ** linuxKernel.packages.linux_6_17.nvidia_x11_legacy340
trace: ** linuxKernel.packages.linux_6_17.nvidia_x11_legacy390
trace: ** linuxKernel.packages.linux_6_17.nvidia_x11_legacy470
trace: ** linuxKernel.packages.linux_6_6.nvidia_dc
trace: ** linuxKernel.packages.linux_6_6.nvidia_dc_535
trace: ** linuxKernel.packages.linux_6_6.nvidia_dc_565
trace: ** linuxKernel.packages.linux_6_6.nvidia_x11_legacy340
trace: ** linuxKernel.packages.linux_6_6.nvidia_x11_legacy390
trace: ** linuxKernel.packages.linux_6_6.nvidia_x11_legacy470
trace: ** linuxKernel.packages.linux_hardened.nvidia_dc
trace: ** linuxKernel.packages.linux_hardened.nvidia_dc_535
trace: ** linuxKernel.packages.linux_hardened.nvidia_dc_565
trace: ** linuxKernel.packages.linux_hardened.nvidia_x11_legacy340
trace: ** linuxKernel.packages.linux_hardened.nvidia_x11_legacy390
trace: ** linuxKernel.packages.linux_hardened.nvidia_x11_legacy470
trace: ** linuxKernel.packages.linux_lqx.nvidia_dc
trace: ** linuxKernel.packages.linux_lqx.nvidia_dc_535
trace: ** linuxKernel.packages.linux_lqx.nvidia_dc_565
trace: ** linuxKernel.packages.linux_lqx.nvidia_x11_legacy340
trace: ** linuxKernel.packages.linux_lqx.nvidia_x11_legacy390
trace: ** linuxKernel.packages.linux_lqx.nvidia_x11_legacy470
trace: ** linuxKernel.packages.linux_xanmod.nvidia_dc
trace: ** linuxKernel.packages.linux_xanmod.nvidia_dc_535
trace: ** linuxKernel.packages.linux_xanmod.nvidia_dc_565
trace: ** linuxKernel.packages.linux_xanmod.nvidia_x11_legacy340
trace: ** linuxKernel.packages.linux_xanmod.nvidia_x11_legacy390
trace: ** linuxKernel.packages.linux_xanmod.nvidia_x11_legacy470
trace: ** linuxKernel.packages.linux_xanmod_latest.nvidia_dc
trace: ** linuxKernel.packages.linux_xanmod_latest.nvidia_dc_535
trace: ** linuxKernel.packages.linux_xanmod_latest.nvidia_dc_565
trace: ** linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy340
trace: ** linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy390
trace: ** linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy470
trace: ** linuxKernel.packages.linux_xanmod_stable.nvidia_dc
trace: ** linuxKernel.packages.linux_xanmod_stable.nvidia_dc_535
trace: ** linuxKernel.packages.linux_xanmod_stable.nvidia_dc_565
trace: ** linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy340
trace: ** linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy390
trace: ** linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy470
trace: ** linuxKernel.packages.linux_zen.nvidia_dc
trace: ** linuxKernel.packages.linux_zen.nvidia_dc_535
trace: ** linuxKernel.packages.linux_zen.nvidia_dc_565
trace: ** linuxKernel.packages.linux_zen.nvidia_x11_legacy340
trace: ** linuxKernel.packages.linux_zen.nvidia_x11_legacy390
trace: ** linuxKernel.packages.linux_zen.nvidia_x11_legacy470
trace: ** linuxPackages.nvidia_dc
trace: ** linuxPackages.nvidia_dc_535
trace: ** linuxPackages.nvidia_dc_565
trace: ** linuxPackages.nvidia_x11_legacy340
trace: ** linuxPackages.nvidia_x11_legacy390
trace: ** linuxPackages.nvidia_x11_legacy470
trace: ** linuxPackages_latest.nvidia_dc
trace: ** linuxPackages_latest.nvidia_dc_535
trace: ** linuxPackages_latest.nvidia_dc_565
trace: ** linuxPackages_latest.nvidia_x11_legacy340
trace: ** linuxPackages_latest.nvidia_x11_legacy390
trace: ** linuxPackages_latest.nvidia_x11_legacy470
trace: ** linuxPackages_lqx.nvidia_dc
trace: ** linuxPackages_lqx.nvidia_dc_535
trace: ** linuxPackages_lqx.nvidia_dc_565
trace: ** linuxPackages_lqx.nvidia_x11_legacy340
trace: ** linuxPackages_lqx.nvidia_x11_legacy390
trace: ** linuxPackages_lqx.nvidia_x11_legacy470
trace: ** linuxPackages_xanmod.nvidia_dc
trace: ** linuxPackages_xanmod.nvidia_dc_535
trace: ** linuxPackages_xanmod.nvidia_dc_565
trace: ** linuxPackages_xanmod.nvidia_x11_legacy340
trace: ** linuxPackages_xanmod.nvidia_x11_legacy390
trace: ** linuxPackages_xanmod.nvidia_x11_legacy470
trace: ** linuxPackages_xanmod_latest.nvidia_dc
trace: ** linuxPackages_xanmod_latest.nvidia_dc_535
trace: ** linuxPackages_xanmod_latest.nvidia_dc_565
trace: ** linuxPackages_xanmod_latest.nvidia_x11_legacy340
trace: ** linuxPackages_xanmod_latest.nvidia_x11_legacy390
trace: ** linuxPackages_xanmod_latest.nvidia_x11_legacy470
trace: ** linuxPackages_xanmod_stable.nvidia_dc
trace: ** linuxPackages_xanmod_stable.nvidia_dc_535
trace: ** linuxPackages_xanmod_stable.nvidia_dc_565
trace: ** linuxPackages_xanmod_stable.nvidia_x11_legacy340
trace: ** linuxPackages_xanmod_stable.nvidia_x11_legacy390
trace: ** linuxPackages_xanmod_stable.nvidia_x11_legacy470
trace: ** linuxPackages_zen.nvidia_dc
trace: ** linuxPackages_zen.nvidia_dc_535
trace: ** linuxPackages_zen.nvidia_dc_565
trace: ** linuxPackages_zen.nvidia_x11_legacy340
trace: ** linuxPackages_zen.nvidia_x11_legacy390
trace: ** linuxPackages_zen.nvidia_x11_legacy470
trace: ** oilrush
trace: ** orbstack
trace: ** ovftool
trace: ** postgresql18Packages.age
trace: ** postgresql18Packages.pgaudit
trace: ** raycast
trace: ** segger-jlink
trace: ** segger-jlink-headless
trace: ** tidgi
trace: ** xxe-pe
trace: ** yabai
```
