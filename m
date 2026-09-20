From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: aarch64-linux packages that have never built successfully on Hydra
Date: Sun, 20 Sep 2026 21:04:02 +0000
Message-ID: <565344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/565344
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_Other tracking issues from the same series:_

- https://github.com/NixOS/nixpkgs/issues/566956
- https://github.com/NixOS/nixpkgs/issues/563742

The following aarch64-linux packages have never been built successfully on Hydra. To clean up our CI and package set, we need help resolving these.

For each package, the solution will likely be one of the following:

- **Fix the build**: If the package is intended to work on aarch64-linux, fix the package by patching the source or adjusting dependencies/build inputs.
- **Restrict the platforms**: If the software fundamentally does not support aarch64-linux, remove aarch64-linux from `meta.platforms` or add aarch64-linux to `meta.badPlatforms`.
- **Mark as broken**: If the package is intended to support aarch64-linux but currently fails to build there and there is no immediate fix, keep aarch64-linux in `meta.platforms` and set `meta.broken = stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64;`.

Some of these packages might be broken across other platforms or across all platforms, so that is also worth investigating.

* [ ] [android-mic](https://hydra.nixos.org/build/345757964)
* [ ] [ath9k-htc-blobless-firmware](https://hydra.nixos.org/build/345230963)
* [ ] [beadwork](https://hydra.nixos.org/build/345751821)
* [ ] [dart_frog_cli](https://hydra.nixos.org/build/345242017)
* [x] [electron_44-bin](https://hydra.nixos.org/build/345245523) https://github.com/NixOS/nixpkgs/pull/563260
* [ ] [empserver](https://hydra.nixos.org/build/345245861)
* [ ] [ete-unwrapped](https://hydra.nixos.org/build/345246284)
* [ ] [fluux-messenger](https://hydra.nixos.org/build/345890338)
* [ ] [freebsd.xf86-video-scfb](https://hydra.nixos.org/build/345248891)
* [ ] [gitbeaker-cli](https://hydra.nixos.org/build/345251340)
* [ ] [gnat16Packages.gpr2](https://hydra.nixos.org/build/345252031)
* [ ] [haskellPackages.GOST34112012-Hash](https://hydra.nixos.org/build/345258391)
* [ ] [haskellPackages.hw-json-simd](https://hydra.nixos.org/build/345269029)
* [ ] [haskellPackages.miso-examples](https://hydra.nixos.org/build/345271432)
* [ ] [haskellPackages.simdutf](https://hydra.nixos.org/build/345276152)
* [ ] [jaspr_cli](https://hydra.nixos.org/build/345285280)
* [ ] [lerna_6](https://hydra.nixos.org/build/345289795)
* [ ] [linuxKernel.packages.linux_5_10.acer-wmi-battery](https://hydra.nixos.org/build/345760953)
* [ ] [linuxKernel.packages.linux_5_10.tbs](https://hydra.nixos.org/build/345761086)
* [ ] [linuxKernel.packages.linux_5_10.tsme-test](https://hydra.nixos.org/build/345761103)
* [ ] [linuxKernel.packages.linux_5_10.virtualboxGuestAdditions](https://hydra.nixos.org/build/345978544)
* [ ] [linuxKernel.packages.linux_5_15.acer-wmi-battery](https://hydra.nixos.org/build/345761140)
* [ ] [linuxKernel.packages.linux_5_15.tbs](https://hydra.nixos.org/build/345761300)
* [ ] [linuxKernel.packages.linux_5_15.tsme-test](https://hydra.nixos.org/build/345761306)
* [ ] [linuxKernel.packages.linux_6_1.acer-wmi-battery](https://hydra.nixos.org/build/345761357)
* [ ] [linuxKernel.packages.linux_6_1.tbs](https://hydra.nixos.org/build/345761519)
* [ ] [linuxKernel.packages.linux_6_1.tsme-test](https://hydra.nixos.org/build/345761539)
* [ ] [linuxKernel.packages.linux_6_12.acer-wmi-battery](https://hydra.nixos.org/build/345875573)
* [ ] [linuxKernel.packages.linux_6_12.mbp2018-bridge-drv](https://hydra.nixos.org/build/345875653)
* [ ] [linuxKernel.packages.linux_6_12.tbs](https://hydra.nixos.org/build/345875715)
* [ ] [linuxKernel.packages.linux_6_12.tsme-test](https://hydra.nixos.org/build/345875736)
* [ ] [linuxKernel.packages.linux_6_18.acer-wmi-battery](https://hydra.nixos.org/build/345761793)
* [ ] [linuxKernel.packages.linux_6_18.mbp2018-bridge-drv](https://hydra.nixos.org/build/345761960)
* [ ] [linuxKernel.packages.linux_6_18.msi-ec](https://hydra.nixos.org/build/345761885)
* [ ] [linuxKernel.packages.linux_6_18.tsme-test](https://hydra.nixos.org/build/345761938)
* [ ] [linuxKernel.packages.linux_6_6.acer-wmi-battery](https://hydra.nixos.org/build/345762002)
* [ ] [linuxKernel.packages.linux_6_6.mbp2018-bridge-drv](https://hydra.nixos.org/build/345762066)
* [ ] [linuxKernel.packages.linux_6_6.tbs](https://hydra.nixos.org/build/345762162)
* [ ] [linuxKernel.packages.linux_6_6.tsme-test](https://hydra.nixos.org/build/345762159)
* [ ] [linuxKernel.packages.linux_7_2.acer-wmi-battery](https://hydra.nixos.org/build/345762217)
* [ ] [linuxKernel.packages.linux_7_2.ajantv2](https://hydra.nixos.org/build/345762220)
* [ ] [linuxKernel.packages.linux_7_2.corefreq](https://hydra.nixos.org/build/345762281)
* [ ] [linuxKernel.packages.linux_7_2.gasket](https://hydra.nixos.org/build/345762262)
* [ ] [linuxKernel.packages.linux_7_2.lkrg](https://hydra.nixos.org/build/345762305)
* [ ] [linuxKernel.packages.linux_7_2.lttng-modules](https://hydra.nixos.org/build/345762287)
* [ ] [linuxKernel.packages.linux_7_2.mbp2018-bridge-drv](https://hydra.nixos.org/build/345762293)
* [ ] [linuxKernel.packages.linux_7_2.msi-ec](https://hydra.nixos.org/build/345762289)
* [ ] [linuxKernel.packages.linux_7_2.nvidia_x11_beta_open](https://hydra.nixos.org/build/345762301)
* [ ] [linuxKernel.packages.linux_7_2.nvidia_x11_vulkan_beta_open](https://hydra.nixos.org/build/345762308)
* [ ] [linuxKernel.packages.linux_7_2.rtl8188eus-aircrack](https://hydra.nixos.org/build/345762370)
* [ ] [linuxKernel.packages.linux_7_2.rtl8189es](https://hydra.nixos.org/build/345762347)
* [ ] [linuxKernel.packages.linux_7_2.rtl8189fs](https://hydra.nixos.org/build/345762332)
* [ ] [linuxKernel.packages.linux_7_2.rtl8821cu](https://hydra.nixos.org/build/345762340)
* [ ] [linuxKernel.packages.linux_7_2.rtl88x2bu](https://hydra.nixos.org/build/345762351)
* [ ] [linuxKernel.packages.linux_7_2.tsme-test](https://hydra.nixos.org/build/345762410)
* [ ] [linuxPackages.acer-wmi-battery](https://hydra.nixos.org/build/345762431) https://github.com/NixOS/nixpkgs/pull/565822
* [ ] [linuxPackages.tsme-test](https://hydra.nixos.org/build/345762583) https://github.com/NixOS/nixpkgs/pull/565822
* [ ] [linuxPackages_latest.acer-wmi-battery](https://hydra.nixos.org/build/345762619) https://github.com/NixOS/nixpkgs/pull/565822
* [ ] [linuxPackages_latest.tsme-test](https://hydra.nixos.org/build/345762788) https://github.com/NixOS/nixpkgs/pull/565822
* [ ] [lixPackageSets.git.nix-serve-ng](https://hydra.nixos.org/build/345762871)
* [ ] [lixPackageSets.latest.nix-serve-ng](https://hydra.nixos.org/build/345762921)
* [ ] [lixPackageSets.lix_2_94.nix-serve-ng](https://hydra.nixos.org/build/345762961)
* [ ] [lixPackageSets.lix_2_95.nix-serve-ng](https://hydra.nixos.org/build/345763016)
* [ ] [lixPackageSets.stable.nix-serve-ng](https://hydra.nixos.org/build/345763043)
* [x] [llvmPackages_22.compiler-rt-no-libc](https://hydra.nixos.org/build/345297920) https://github.com/NixOS/nixpkgs/pull/566346
* [x] [llvmPackages_23.clang-manpages](https://hydra.nixos.org/build/345298012) https://github.com/NixOS/nixpkgs/pull/567728
* [x] [llvmPackages_23.compiler-rt-no-libc](https://hydra.nixos.org/build/345298051) https://github.com/NixOS/nixpkgs/pull/566346
* [x] [llvmPackages_23.lldb-manpages](https://hydra.nixos.org/build/345890690) https://github.com/NixOS/nixpkgs/pull/567728
* [x] [llvmPackages_23.llvm-manpages](https://hydra.nixos.org/build/345298101) https://github.com/NixOS/nixpkgs/pull/567728
* [ ] [llvmPackages_23.openmp](https://hydra.nixos.org/build/345298112)
* [ ] [mono_repo](https://hydra.nixos.org/build/345305824)
* [ ] [netbsd.libcurses](https://hydra.nixos.org/build/345307960)
* [ ] [netbsd.locale](https://hydra.nixos.org/build/345307968)
* [ ] [netbsd.make](https://hydra.nixos.org/build/345307975) https://github.com/NixOS/nixpkgs/pull/565687
* [ ] [newlib](https://hydra.nixos.org/build/345308230)
* [ ] [newlib-nano](https://hydra.nixos.org/build/345308233)
* [ ] [nexa](https://hydra.nixos.org/build/345308260)
* [ ] [ocamlPackages.janeStreet.janestreet_cpuid](https://hydra.nixos.org/build/345312220)
* [ ] [ocamlPackages.janestreet_cpuid](https://hydra.nixos.org/build/345312538)
* [ ] [ocamlPackages_latest.janeStreet.janestreet_cpuid](https://hydra.nixos.org/build/345316181)
* [ ] [ocamlPackages_latest.janestreet_cpuid](https://hydra.nixos.org/build/345316496)
* [ ] [onednn_2](https://hydra.nixos.org/build/345319109)
* [ ] [openbsd.cap_mkdb](https://hydra.nixos.org/build/345319387)
* [ ] [openbsd.makedev](https://hydra.nixos.org/build/345319420)
* [ ] [openbsd.mount](https://hydra.nixos.org/build/345319405)
* [ ] [openbsd.pfctl](https://hydra.nixos.org/build/345319411)
* [ ] [openbsd.su](https://hydra.nixos.org/build/345319415)
* [ ] [openbsd.sysctl](https://hydra.nixos.org/build/345319417)
* [ ] [pam_xdg](https://hydra.nixos.org/build/345320885)
* [ ] [pdf-cli](https://hydra.nixos.org/build/345321731)
* [ ] [python313Packages.alphashape](https://hydra.nixos.org/build/345988342)
* [ ] [python313Packages.donut-shellcode](https://hydra.nixos.org/build/345347607)
* [ ] [python313Packages.line-profiler](https://hydra.nixos.org/build/345354134)
* [ ] [python313Packages.openbabel](https://hydra.nixos.org/build/345358171)
* [ ] [python313Packages.stockfish](https://hydra.nixos.org/build/345368086)
* [ ] [python314Packages.aiohttp-client-cache](https://hydra.nixos.org/build/345374389)
* [ ] [python314Packages.aiokef](https://hydra.nixos.org/build/345374355)
* [ ] [python314Packages.alphashape](https://hydra.nixos.org/build/345988627)
* [x] [python314Packages.base64io](https://hydra.nixos.org/build/345377079) https://github.com/NixOS/nixpkgs/pull/566228
* [ ] [python314Packages.btrsync](https://hydra.nixos.org/build/345377775)
* [ ] [python314Packages.class-doc](https://hydra.nixos.org/build/345378335)
* [ ] [python314Packages.cx-freeze](https://hydra.nixos.org/build/345379360)
* [ ] [python314Packages.dbt-common](https://hydra.nixos.org/build/345379652)
* [ ] [python314Packages.django-cacheops](https://hydra.nixos.org/build/345380247)
* [ ] [python314Packages.donut-shellcode](https://hydra.nixos.org/build/345380954)
* [ ] [python314Packages.elastic-apm](https://hydra.nixos.org/build/345381422)
* [ ] [python314Packages.graphite-web](https://hydra.nixos.org/build/345383755)
* [ ] [python314Packages.hmmlearn](https://hydra.nixos.org/build/345384355)
* [ ] [python314Packages.libbs](https://hydra.nixos.org/build/345387157)
* [ ] [python314Packages.line-profiler](https://hydra.nixos.org/build/345387428)
* [ ] [python314Packages.nuitka](https://hydra.nixos.org/build/345391049)
* [ ] [python314Packages.openbabel](https://hydra.nixos.org/build/345391462)
* [ ] [python314Packages.opentelemetry-instrumentation-urllib3](https://hydra.nixos.org/build/345391676)
* [ ] [python314Packages.plum-py](https://hydra.nixos.org/build/345392919)
* [ ] [python314Packages.pykdtree](https://hydra.nixos.org/build/345394994)
* [ ] [python314Packages.python-fx](https://hydra.nixos.org/build/345397216)
* [ ] [python314Packages.python-prctl](https://hydra.nixos.org/build/345397507)
* [ ] [python314Packages.requirements-detector](https://hydra.nixos.org/build/345398784)
* [ ] [python314Packages.snowflake-connector-python](https://hydra.nixos.org/build/345400409)
* [ ] [python314Packages.stockfish](https://hydra.nixos.org/build/345401361)
* [ ] [rp](https://hydra.nixos.org/build/345410458)
* [ ] [sbclPackages.cl-gtk2-glib](https://hydra.nixos.org/build/345416864)
* [ ] [sbclPackages.qt-libs](https://hydra.nixos.org/build/345417613)
* [ ] [schildi-revenge](https://hydra.nixos.org/build/345419099)
* [ ] [stoolap](https://hydra.nixos.org/build/345421695)
* [ ] [tcl9Packages.tclx](https://hydra.nixos.org/build/345423312)
* [ ] [tests.auto-patchelf-structured-log](https://hydra.nixos.org/build/345424623)
* [ ] [tests.build-environment-info](https://hydra.nixos.org/build/345424630)
* [ ] [tests.home-assistant-components.lyngdorf](https://hydra.nixos.org/build/345663509)
* [ ] [todds](https://hydra.nixos.org/build/345430710)
* [ ] [webdev](https://hydra.nixos.org/build/345438515)

Note: `postgresql19Packages.*` are currently expected to fail. They should only be added to this list once PostgreSQL 19 is out of beta.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/565344
