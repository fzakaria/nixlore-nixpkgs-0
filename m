From: "wetisobe" <wetisobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.tuxedo-drivers: 4.14.0 -> 4.15.4
Date: Wed, 10 Sep 2025 04:44:20 +0000
Message-ID: <441147.c3273301983@nixpkgs.nixlore.dev>
In-Reply-To: <441147@nixpkgs.nixlore.dev>
References: <441147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441147#issuecomment-3273301983
X-GitHub-Login: wetisobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 441147`
Commit: `73559ecd6516a0de55c571c9e9056fd3dc664939`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- linuxKernel.packages.linux_5_10.tuxedo-drivers
- linuxKernel.packages.linux_5_15.tuxedo-drivers

  :white_check_mark: 11 packages built:

- linuxKernel.packages.linux_6_1.tuxedo-drivers
- linuxPackages.tuxedo-drivers (linuxKernel.packages.linux_6_12.tuxedo-drivers)
- linuxKernel.packages.linux_hardened.tuxedo-drivers (linuxKernel.packages.linux_6_12_hardened.tuxedo-drivers)
- linuxPackages_latest.tuxedo-drivers (linuxKernel.packages.linux_6_16.tuxedo-drivers)
- linuxKernel.packages.linux_6_6.tuxedo-drivers
- linuxPackages_latest-libre.tuxedo-drivers (linuxKernel.packages.linux_latest_libre.tuxedo-drivers)
- linuxPackages-libre.tuxedo-drivers (linuxKernel.packages.linux_libre.tuxedo-drivers)
- linuxPackages_lqx.tuxedo-drivers (linuxKernel.packages.linux_lqx.tuxedo-drivers)
- linuxPackages_xanmod.tuxedo-drivers (linuxKernel.packages.linux_xanmod.tuxedo-drivers)
- linuxPackages_xanmod_latest.tuxedo-drivers (linuxKernel.packages.linux_xanmod_latest.tuxedo-drivers, linuxPackages_xanmod_stable.tuxedo-drivers)
- linuxPackages_zen.tuxedo-drivers (linuxKernel.packages.linux_zen.tuxedo-drivers)

---

Error logs: `x86_64-linux`

linuxKernel.packages.linux_5_10.tuxedo-drivers
<pre>/build/source/src/tuxedo_nb05/tuxedo_nb05_power_profiles.c: In function &#x27;tuxedo_nb05_power_profiles_probe&#x27;:
/build/source/src/tuxedo_nb05/tuxedo_nb05_power_profiles.c:331:9: warning: ISO C90 forbids mixed declarations and code [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeclaration-after-statement-Wdeclaration-after-statement8;;]
  331 |         const struct platform_device_info pinfo = {
      |         ^~~~~
/build/source/src/tuxedo_nb05/tuxedo_nb05_power_profiles.c: In function &#x27;tuxedo_nb05_power_profiles_remove&#x27;:
/build/source/src/tuxedo_nb05/tuxedo_nb05_power_profiles.c:360:9: error: implicit declaration of function &#x27;timer_delete&#x27;; did you mean &#x27;timer_reduce&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Werror=implicit-function-declaration8;;]
  360 |         timer_delete(&amp;profile_changed_timer);
      |         ^~~~~~~~~~~~
      |         timer_reduce
/build/source/src/tuxedo_nb05/tuxedo_nb05_power_profiles.c:361:9: warning: ISO C90 forbids mixed declarations and code [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeclaration-after-statement-Wdeclaration-after-statement8;;]
  361 |         struct driver_data_t *driver_data = dev_get_drvdata(&amp;wdev-&gt;dev);
      |         ^~~~~~
cc1: some warnings being treated as errors
make[5]: *** [/nix/store/l0j35j1hgkiiz1lc6fps0nimbkxk8rgd-linux-5.10.242-dev/lib/modules/5.10.242/source/scripts/Makefile.build:286: /build/source/src/tuxedo_nb05/tuxedo_nb05_power_profiles.o] Error 1
make[4]: *** [/nix/store/l0j35j1hgkiiz1lc6fps0nimbkxk8rgd-linux-5.10.242-dev/lib/modules/5.10.242/source/scripts/Makefile.build:503: /build/source/src/tuxedo_nb05] Error 2
make[3]: *** [/nix/store/l0j35j1hgkiiz1lc6fps0nimbkxk8rgd-linux-5.10.242-dev/lib/modules/5.10.242/source/scripts/Makefile.build:503: /build/source/src] Error 2
make[2]: *** [/nix/store/l0j35j1hgkiiz1lc6fps0nimbkxk8rgd-linux-5.10.242-dev/lib/modules/5.10.242/source/Makefile:1851: /build/source] Error 2
make[1]: *** [/nix/store/l0j35j1hgkiiz1lc6fps0nimbkxk8rgd-linux-5.10.242-dev/lib/modules/5.10.242/source/Makefile:192: __sub-make] Error 2
make[1]: Leaving directory &#x27;/nix/store/l0j35j1hgkiiz1lc6fps0nimbkxk8rgd-linux-5.10.242-dev/lib/modules/5.10.242/build&#x27;
make: *** [Makefile:29: all] Error 2</pre>

linuxKernel.packages.linux_5_15.tuxedo-drivers
<pre>      |         ^~~
/build/source/src/tuxedo_nb05/tuxedo_nb05_power_profiles.c: In function &#x27;tuxedo_nb05_power_profiles_probe&#x27;:
/build/source/src/tuxedo_nb05/tuxedo_nb05_power_profiles.c:331:9: warning: ISO C90 forbids mixed declarations and code [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeclaration-after-statement-Wdeclaration-after-statement8;;]
  331 |         const struct platform_device_info pinfo = {
      |         ^~~~~
/build/source/src/tuxedo_nb05/tuxedo_nb05_power_profiles.c: In function &#x27;tuxedo_nb05_power_profiles_remove&#x27;:
/build/source/src/tuxedo_nb05/tuxedo_nb05_power_profiles.c:360:9: error: implicit declaration of function &#x27;timer_delete&#x27;; did you mean &#x27;timer_reduce&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Werror=implicit-function-declaration8;;]
  360 |         timer_delete(&amp;profile_changed_timer);
      |         ^~~~~~~~~~~~
      |         timer_reduce
/build/source/src/tuxedo_nb05/tuxedo_nb05_power_profiles.c:361:9: warning: ISO C90 forbids mixed declarations and code [8;;https://gcc.gnu.org/onlinedocs/gcc-14.3.0/gcc/Warning-Options.html#index-Wdeclaration-after-statement-Wdeclaration-after-statement8;;]
  361 |         struct driver_data_t *driver_data = dev_get_drvdata(&amp;wdev-&gt;dev);
      |         ^~~~~~
cc1: some warnings being treated as errors
make[4]: *** [/nix/store/qx7pnyf5ajybqwvssgpav0gpjyfwxfy9-linux-5.15.191-dev/lib/modules/5.15.191/source/scripts/Makefile.build:289: /build/source/src/tuxedo_nb05/tuxedo_nb05_power_profiles.o] Error 1
make[3]: *** [/nix/store/qx7pnyf5ajybqwvssgpav0gpjyfwxfy9-linux-5.15.191-dev/lib/modules/5.15.191/source/scripts/Makefile.build:552: /build/source/src/tuxedo_nb05] Error 2
make[2]: *** [/nix/store/qx7pnyf5ajybqwvssgpav0gpjyfwxfy9-linux-5.15.191-dev/lib/modules/5.15.191/source/scripts/Makefile.build:552: /build/source/src] Error 2
make[1]: *** [/nix/store/qx7pnyf5ajybqwvssgpav0gpjyfwxfy9-linux-5.15.191-dev/lib/modules/5.15.191/source/Makefile:1926: /build/source] Error 2
make[1]: Leaving directory &#x27;/nix/store/qx7pnyf5ajybqwvssgpav0gpjyfwxfy9-linux-5.15.191-dev/lib/modules/5.15.191/build&#x27;
make: *** [Makefile:29: all] Error 2</pre>
