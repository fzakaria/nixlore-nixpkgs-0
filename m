From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edgetx: 2.11.3 -> 2.11.5
Date: Sat, 02 May 2026 09:46:40 +0000
Message-ID: <500343.c4363528538@nixpkgs.nixlore.dev>
In-Reply-To: <500343@nixpkgs.nixlore.dev>
References: <500343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500343#issuecomment-4363528538
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm doesn't seem to build:

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 500343`
Commit: `95634e203d9dca96ef88b8a59725508a71341cb9`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- edgetx

---

Error logs: `x86_64-linux`

edgetx
<pre>[620/638] Building CXX object radio/src/CMakeFiles/radiolib_native.dir/pulses/pxx1.cpp.o
[621/638] Building CXX object radio/src/targets/simu/CMakeFiles/simu_drivers.dir/simulcd.cpp.o
[622/638] Building CXX object radio/src/CMakeFiles/radiolib_native.dir/pulses/dsmp.cpp.o
[623/638] Building CXX object radio/src/CMakeFiles/radiolib_native.dir/pulses/sbus.cpp.o
[624/638] Building CXX object radio/src/targets/simu/CMakeFiles/simu_drivers.dir/simueeprom.cpp.o
[625/638] Building CXX object radio/src/targets/simu/CMakeFiles/simu_drivers.dir/switch_driver.cpp.o
[626/638] Building CXX object radio/src/CMakeFiles/radiolib_native.dir/gui/colorlcd/model/model_usbjoystick.cpp.o
[627/638] Building CXX object radio/src/targets/simu/CMakeFiles/simu_drivers.dir/adc_driver.cpp.o
[628/638] Building CXX object radio/src/CMakeFiles/radiolib_native.dir/gui/colorlcd/radio/radio_theme.cpp.o
[629/638] Building CXX object radio/src/targets/simu/CMakeFiles/simu_drivers.dir/simpgmspace.cpp.o
[630/638] Building CXX object radio/src/targets/simu/CMakeFiles/simu_drivers.dir/simufatfs.cpp.o
[631/638] Building CXX object radio/src/CMakeFiles/radiolib_native.dir/gui/colorlcd/module/access_settings.cpp.o
[632/638] Building CXX object radio/src/CMakeFiles/radiolib_native.dir/gui/colorlcd/radio/radio_setup.cpp.o
[633/638] Building CXX object radio/src/targets/simu/CMakeFiles/edgetx-t15-simulator.dir/edgetx-t15-simulator_autogen/mocs_compilation.cpp.o
[634/638] Building CXX object radio/src/targets/simu/CMakeFiles/edgetx-t15-simulator.dir/moc_opentxsimulator.cpp.o
[635/638] Building CXX object radio/src/targets/simu/CMakeFiles/edgetx-t15-simulator.dir/__/__/__/__/companion/src/simulation/moc_simulatorinterface.cpp.o
[636/638] Building CXX object radio/src/targets/simu/CMakeFiles/edgetx-t15-simulator.dir/opentxsimulator.cpp.o
[637/638] Linking CXX shared library libedgetx-t15-simulator.so
/build/source
Unknown target: t15pro</pre>

Sorry for taking so long.

Can you avoid reordeing the targets list also? Or as a separate commit maybe so that the diff is more readable for adding new targets.
