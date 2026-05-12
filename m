From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] adslib: 0-unstable-2021-11-07 -> 0-unstable-2026-04-27
Date: Tue, 12 May 2026 20:20:36 +0000
Message-ID: <515286.c4434450515@nixpkgs.nixlore.dev>
In-Reply-To: <515286@nixpkgs.nixlore.dev>
References: <515286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515286#issuecomment-4434450515
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 515286`
Commit: `a1e100de9f1dafca8d0fcfe9e98151601e348114`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- adslib
- python313Packages.pyads
- python313Packages.pyads.dist
- python314Packages.pyads
- python314Packages.pyads.dist

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- adslib
- python313Packages.pyads
- python313Packages.pyads.dist
- python314Packages.pyads
- python314Packages.pyads.dist

---
### `x86_64-darwin`

  :x: 5 packages failed to build:

- adslib
- python313Packages.pyads
- python313Packages.pyads.dist
- python314Packages.pyads
- python314Packages.pyads.dist

---
### `aarch64-darwin`

  :x: 5 packages failed to build:

- adslib
- python313Packages.pyads
- python313Packages.pyads.dist
- python314Packages.pyads
- python314Packages.pyads.dist

---

Error logs: `x86_64-darwin`

adslib
<pre>Installing /nix/var/nix/builds/nix-63923-867375510/source/AdsLib/Semaphore.h to /nix/store/alh3qva9blwnjmmjh0mhjdcbhazn1n9p-adslib-0-unstable-2026-04-27/include/AdsLib
Installing /nix/var/nix/builds/nix-63923-867375510/source/AdsLib/Sockets.h to /nix/store/alh3qva9blwnjmmjh0mhjdcbhazn1n9p-adslib-0-unstable-2026-04-27/include/AdsLib
Installing /nix/var/nix/builds/nix-63923-867375510/source/AdsLib/SymbolAccess.h to /nix/store/alh3qva9blwnjmmjh0mhjdcbhazn1n9p-adslib-0-unstable-2026-04-27/include/AdsLib
Installing /nix/var/nix/builds/nix-63923-867375510/source/AdsLib/TwinCAT/AdsDef.h to /nix/store/alh3qva9blwnjmmjh0mhjdcbhazn1n9p-adslib-0-unstable-2026-04-27/include/AdsLib
Installing /nix/var/nix/builds/nix-63923-867375510/source/AdsLib/TwinCAT/AdsLib.h to /nix/store/alh3qva9blwnjmmjh0mhjdcbhazn1n9p-adslib-0-unstable-2026-04-27/include/AdsLib
Installing /nix/var/nix/builds/nix-63923-867375510/source/AdsLib/bhf/ParameterList.h to /nix/store/alh3qva9blwnjmmjh0mhjdcbhazn1n9p-adslib-0-unstable-2026-04-27/include/AdsLib
Installing /nix/var/nix/builds/nix-63923-867375510/source/AdsLib/bhf/StringToInteger.h to /nix/store/alh3qva9blwnjmmjh0mhjdcbhazn1n9p-adslib-0-unstable-2026-04-27/include/AdsLib
Installing /nix/var/nix/builds/nix-63923-867375510/source/AdsLib/bhf/WindowsQuirks.h to /nix/store/alh3qva9blwnjmmjh0mhjdcbhazn1n9p-adslib-0-unstable-2026-04-27/include/AdsLib
Installing /nix/var/nix/builds/nix-63923-867375510/source/AdsLib/standalone/AdsDef.h to /nix/store/alh3qva9blwnjmmjh0mhjdcbhazn1n9p-adslib-0-unstable-2026-04-27/include/AdsLib
Installing /nix/var/nix/builds/nix-63923-867375510/source/AdsLib/standalone/AdsLib.h to /nix/store/alh3qva9blwnjmmjh0mhjdcbhazn1n9p-adslib-0-unstable-2026-04-27/include/AdsLib
Installing /nix/var/nix/builds/nix-63923-867375510/source/AdsLib/wrap_endian.h to /nix/store/alh3qva9blwnjmmjh0mhjdcbhazn1n9p-adslib-0-unstable-2026-04-27/include/AdsLib
Installing /nix/var/nix/builds/nix-63923-867375510/source/AdsLib/wrap_registry.h to /nix/store/alh3qva9blwnjmmjh0mhjdcbhazn1n9p-adslib-0-unstable-2026-04-27/include/AdsLib
Installing /nix/var/nix/builds/nix-63923-867375510/source/AdsLib/wrap_socket.h to /nix/store/alh3qva9blwnjmmjh0mhjdcbhazn1n9p-adslib-0-unstable-2026-04-27/include/AdsLib
Installing /nix/var/nix/builds/nix-63923-867375510/source/build/meson-private/AdsLib.pc to /nix/store/alh3qva9blwnjmmjh0mhjdcbhazn1n9p-adslib-0-unstable-2026-04-27/lib/pkgconfig
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-63923-867375510/ in /nix/store/alh3qva9blwnjmmjh0mhjdcbhazn1n9p-adslib-0-unstable-2026-04-27...
patching script interpreter paths in /nix/store/alh3qva9blwnjmmjh0mhjdcbhazn1n9p-adslib-0-unstable-2026-04-27
stripping (with command strip and flags -S) in  /nix/store/alh3qva9blwnjmmjh0mhjdcbhazn1n9p-adslib-0-unstable-2026-04-27/lib
ERROR: noBrokenSymlinks: the symlink /nix/store/alh3qva9blwnjmmjh0mhjdcbhazn1n9p-adslib-0-unstable-2026-04-27/lib/adslib.so points to a missing target: /nix/store/alh3qva9blwnjmmjh0mhjdcbhazn1n9p-adslib-0-unstable-2026-04-27/lib/libadslib.so
ERROR: noBrokenSymlinks: found 1 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks</pre>

---

Error logs: `aarch64-darwin`

adslib
<pre>Installing /nix/var/nix/builds/nix-63144-2721220806/source/AdsLib/Semaphore.h to /nix/store/b30c4pf2pr73j4flw1j2i7mmg68adhm8-adslib-0-unstable-2026-04-27/include/AdsLib
Installing /nix/var/nix/builds/nix-63144-2721220806/source/AdsLib/Sockets.h to /nix/store/b30c4pf2pr73j4flw1j2i7mmg68adhm8-adslib-0-unstable-2026-04-27/include/AdsLib
Installing /nix/var/nix/builds/nix-63144-2721220806/source/AdsLib/SymbolAccess.h to /nix/store/b30c4pf2pr73j4flw1j2i7mmg68adhm8-adslib-0-unstable-2026-04-27/include/AdsLib
Installing /nix/var/nix/builds/nix-63144-2721220806/source/AdsLib/TwinCAT/AdsDef.h to /nix/store/b30c4pf2pr73j4flw1j2i7mmg68adhm8-adslib-0-unstable-2026-04-27/include/AdsLib
Installing /nix/var/nix/builds/nix-63144-2721220806/source/AdsLib/TwinCAT/AdsLib.h to /nix/store/b30c4pf2pr73j4flw1j2i7mmg68adhm8-adslib-0-unstable-2026-04-27/include/AdsLib
Installing /nix/var/nix/builds/nix-63144-2721220806/source/AdsLib/bhf/ParameterList.h to /nix/store/b30c4pf2pr73j4flw1j2i7mmg68adhm8-adslib-0-unstable-2026-04-27/include/AdsLib
Installing /nix/var/nix/builds/nix-63144-2721220806/source/AdsLib/bhf/StringToInteger.h to /nix/store/b30c4pf2pr73j4flw1j2i7mmg68adhm8-adslib-0-unstable-2026-04-27/include/AdsLib
Installing /nix/var/nix/builds/nix-63144-2721220806/source/AdsLib/bhf/WindowsQuirks.h to /nix/store/b30c4pf2pr73j4flw1j2i7mmg68adhm8-adslib-0-unstable-2026-04-27/include/AdsLib
Installing /nix/var/nix/builds/nix-63144-2721220806/source/AdsLib/standalone/AdsDef.h to /nix/store/b30c4pf2pr73j4flw1j2i7mmg68adhm8-adslib-0-unstable-2026-04-27/include/AdsLib
Installing /nix/var/nix/builds/nix-63144-2721220806/source/AdsLib/standalone/AdsLib.h to /nix/store/b30c4pf2pr73j4flw1j2i7mmg68adhm8-adslib-0-unstable-2026-04-27/include/AdsLib
Installing /nix/var/nix/builds/nix-63144-2721220806/source/AdsLib/wrap_endian.h to /nix/store/b30c4pf2pr73j4flw1j2i7mmg68adhm8-adslib-0-unstable-2026-04-27/include/AdsLib
Installing /nix/var/nix/builds/nix-63144-2721220806/source/AdsLib/wrap_registry.h to /nix/store/b30c4pf2pr73j4flw1j2i7mmg68adhm8-adslib-0-unstable-2026-04-27/include/AdsLib
Installing /nix/var/nix/builds/nix-63144-2721220806/source/AdsLib/wrap_socket.h to /nix/store/b30c4pf2pr73j4flw1j2i7mmg68adhm8-adslib-0-unstable-2026-04-27/include/AdsLib
Installing /nix/var/nix/builds/nix-63144-2721220806/source/build/meson-private/AdsLib.pc to /nix/store/b30c4pf2pr73j4flw1j2i7mmg68adhm8-adslib-0-unstable-2026-04-27/lib/pkgconfig
Running phase: fixupPhase
checking for references to /nix/var/nix/builds/nix-63144-2721220806/ in /nix/store/b30c4pf2pr73j4flw1j2i7mmg68adhm8-adslib-0-unstable-2026-04-27...
patching script interpreter paths in /nix/store/b30c4pf2pr73j4flw1j2i7mmg68adhm8-adslib-0-unstable-2026-04-27
stripping (with command strip and flags -S) in  /nix/store/b30c4pf2pr73j4flw1j2i7mmg68adhm8-adslib-0-unstable-2026-04-27/lib
ERROR: noBrokenSymlinks: the symlink /nix/store/b30c4pf2pr73j4flw1j2i7mmg68adhm8-adslib-0-unstable-2026-04-27/lib/adslib.so points to a missing target: /nix/store/b30c4pf2pr73j4flw1j2i7mmg68adhm8-adslib-0-unstable-2026-04-27/lib/libadslib.so
ERROR: noBrokenSymlinks: found 1 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks</pre>
