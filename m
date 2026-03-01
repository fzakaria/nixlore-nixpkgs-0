From: "Rucadi" <Rucadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] removed
Date: Sun, 01 Mar 2026 18:17:26 +0000
Message-ID: <495556.c3980681206@nixpkgs.nixlore.dev>
In-Reply-To: <495556@nixpkgs.nixlore.dev>
References: <495556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495556#issuecomment-3980681206
X-GitHub-Login: Rucadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 495556`
Commit: `2cc4ac655b7e64cca155f8f219149695fdab9b11`

---
### `x86_64-linux`

  :x: 21 packages failed to build:

- gnat16Packages.gnatcoll-core
- gnat16Packages.gnatcoll-cpp
- gnat16Packages.gnatcoll-db2ada
- gnat16Packages.gnatcoll-gmp
- gnat16Packages.gnatcoll-iconv
- gnat16Packages.gnatcoll-lzma
- gnat16Packages.gnatcoll-omp
- gnat16Packages.gnatcoll-postgres
- gnat16Packages.gnatcoll-python3
- gnat16Packages.gnatcoll-readline
- gnat16Packages.gnatcoll-sql
- gnat16Packages.gnatcoll-sqlite
- gnat16Packages.gnatcoll-syslog
- gnat16Packages.gnatcoll-xref
- gnat16Packages.gnatcoll-zlib
- gnat16Packages.gnatinspect
- gnat16Packages.gnatprove
- gnat16Packages.gpr2
- gnat16Packages.gprbuild
- gnat16Packages.gprbuild-boot
- gnat16Packages.xmlada

  :white_check_mark: 15 packages built:

- gcc16
- gcc16.info
- gcc16.man
- gcc16Stdenv
- gccgo16
- gccgo16.info
- gccgo16.man
- gfortran16
- gfortran16.info
- gfortran16.man
- gnat16 (gnat16Packages.gnat)
- gnat16.info (gnat16Packages.gnat.info)
- gnat16.man (gnat16Packages.gnat.man)
- tests.cc-wrapper.gccTests.gcc16Stdenv
- tests.cc-wrapper.supported

---

Error logs: `x86_64-linux`

gnat16Packages.gprbuild-boot
<pre>gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/dyr07kdsmjhq84qvjaf03l740r84wzs6-gnat-wrapper-16.0.1.20260222/bin/ -I- /build/gprbuild-25.0.0/gpr/src/gpr-names.adb
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/dyr07kdsmjhq84qvjaf03l740r84wzs6-gnat-wrapper-16.0.1.20260222/bin/ -I- /build/gprbuild-25.0.0/gpr/src/gpr-opt.ads
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/dyr07kdsmjhq84qvjaf03l740r84wzs6-gnat-wrapper-16.0.1.20260222/bin/ -I- /build/gprbuild-25.0.0/gpr/src/gpr-osint.adb
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/dyr07kdsmjhq84qvjaf03l740r84wzs6-gnat-wrapper-16.0.1.20260222/bin/ -I- /build/gprbuild-25.0.0/gpr/src/gpr-output.adb
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/dyr07kdsmjhq84qvjaf03l740r84wzs6-gnat-wrapper-16.0.1.20260222/bin/ -I- /build/gprbuild-25.0.0/gpr/src/gpr-proc.adb
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/dyr07kdsmjhq84qvjaf03l740r84wzs6-gnat-wrapper-16.0.1.20260222/bin/ -I- /build/gprbuild-25.0.0/gpr/src/gpr-script.adb
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/dyr07kdsmjhq84qvjaf03l740r84wzs6-gnat-wrapper-16.0.1.20260222/bin/ -I- /build/gprbuild-25.0.0/gpr/src/gpr-snames.adb
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/dyr07kdsmjhq84qvjaf03l740r84wzs6-gnat-wrapper-16.0.1.20260222/bin/ -I- /build/gprbuild-25.0.0/gpr/src/gpr-tree.adb
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/dyr07kdsmjhq84qvjaf03l740r84wzs6-gnat-wrapper-16.0.1.20260222/bin/ -I- /build/gprbuild-25.0.0/gpr/src/gpr-util.adb
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/dyr07kdsmjhq84qvjaf03l740r84wzs6-gnat-wrapper-16.0.1.20260222/bin/ -I- /build/gprbuild-25.0.0/gpr/src/gpr-util-aux.adb
gpr-osint.adb:30:06: warning: &quot;System.CRTL&quot; is an internal GNAT unit [-gnatwi]
gpr-osint.adb:30:06: warning: use of this unit is non-portable and version-dependent [-gnatwi]
gpr-osint.adb:31:06: warning: &quot;System.OS_Constants&quot; is an internal GNAT unit [-gnatwi]
gpr-osint.adb:31:06: warning: use of this unit is non-portable and version-dependent [-gnatwi]
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/dyr07kdsmjhq84qvjaf03l740r84wzs6-gnat-wrapper-16.0.1.20260222/bin/ -I- /build/gprbuild-25.0.0/gpr/src/gpr_build_util.adb
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/dyr07kdsmjhq84qvjaf03l740r84wzs6-gnat-wrapper-16.0.1.20260222/bin/ -I- /build/gprbuild-25.0.0/src/gprbuild.adb
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/dyr07kdsmjhq84qvjaf03l740r84wzs6-gnat-wrapper-16.0.1.20260222/bin/ -I- /build/gprbuild-25.0.0/src/gprbuild-compile.adb
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/dyr07kdsmjhq84qvjaf03l740r84wzs6-gnat-wrapper-16.0.1.20260222/bin/ -I- /build/gprbuild-25.0.0/src/gprbuild-link.adb
gpr-compilation-process.adb:44:29: error: operator for type &quot;String&quot; is not declared in &quot;Env_Maps&quot;
gnatmake: &quot;/build/gprbuild-25.0.0/gpr/src/gpr-compilation-process.adb&quot; compilation error</pre>
