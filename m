From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc16, gccgo16, gfortran16, gnat16: init at 16.1.0
Date: Sat, 02 May 2026 08:34:40 +0000
Message-ID: <515185.c4363416772@nixpkgs.nixlore.dev>
In-Reply-To: <515185@nixpkgs.nixlore.dev>
References: <515185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515185#issuecomment-4363416772
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 515185`
Commit: `bd427e1bbea9a086e9f8c3dbca07d4849a0d2154`

---
### `x86_64-linux`

  :x: 20 packages failed to build:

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
- gnat16Packages.gpr2
- gnat16Packages.gprbuild
- gnat16Packages.gprbuild-boot
- gnat16Packages.xmlada

  :white_check_mark: 16 packages built:

- fastStdenv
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
- gnat16
- gnat16.info
- gnat16.man
- tests.cc-wrapper.gccTests.gcc16Stdenv
- tests.cc-wrapper.supported

---

Error logs: `x86_64-linux`

gnat16Packages.gprbuild-boot
<pre>gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/r53bfycnwhvh1k0lzws22i485qr7r0wq-gnat-wrapper-16.1.0/bin/ -I- /build/gprbuild-25.0.0/gpr/src/gpr-err.adb
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/r53bfycnwhvh1k0lzws22i485qr7r0wq-gnat-wrapper-16.1.0/bin/ -I- /build/gprbuild-25.0.0/gpr/src/gpr-jobserver.adb
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/r53bfycnwhvh1k0lzws22i485qr7r0wq-gnat-wrapper-16.1.0/bin/ -I- /build/gprbuild-25.0.0/gpr/src/gpr-names.adb
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/r53bfycnwhvh1k0lzws22i485qr7r0wq-gnat-wrapper-16.1.0/bin/ -I- /build/gprbuild-25.0.0/gpr/src/gpr-opt.ads
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/r53bfycnwhvh1k0lzws22i485qr7r0wq-gnat-wrapper-16.1.0/bin/ -I- /build/gprbuild-25.0.0/gpr/src/gpr-osint.adb
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/r53bfycnwhvh1k0lzws22i485qr7r0wq-gnat-wrapper-16.1.0/bin/ -I- /build/gprbuild-25.0.0/gpr/src/gpr-output.adb
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/r53bfycnwhvh1k0lzws22i485qr7r0wq-gnat-wrapper-16.1.0/bin/ -I- /build/gprbuild-25.0.0/gpr/src/gpr-proc.adb
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/r53bfycnwhvh1k0lzws22i485qr7r0wq-gnat-wrapper-16.1.0/bin/ -I- /build/gprbuild-25.0.0/gpr/src/gpr-script.adb
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/r53bfycnwhvh1k0lzws22i485qr7r0wq-gnat-wrapper-16.1.0/bin/ -I- /build/gprbuild-25.0.0/gpr/src/gpr-snames.adb
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/r53bfycnwhvh1k0lzws22i485qr7r0wq-gnat-wrapper-16.1.0/bin/ -I- /build/gprbuild-25.0.0/gpr/src/gpr-tree.adb
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/r53bfycnwhvh1k0lzws22i485qr7r0wq-gnat-wrapper-16.1.0/bin/ -I- /build/gprbuild-25.0.0/gpr/src/gpr-util.adb
gpr-osint.adb:30:06: warning: &quot;System.CRTL&quot; is an internal GNAT unit [-gnatwi]
gpr-osint.adb:30:06: warning: use of this unit is non-portable and version-dependent [-gnatwi]
gpr-osint.adb:31:06: warning: &quot;System.OS_Constants&quot; is an internal GNAT unit [-gnatwi]
gpr-osint.adb:31:06: warning: use of this unit is non-portable and version-dependent [-gnatwi]
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/r53bfycnwhvh1k0lzws22i485qr7r0wq-gnat-wrapper-16.1.0/bin/ -I- /build/gprbuild-25.0.0/gpr/src/gpr-util-aux.adb
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/r53bfycnwhvh1k0lzws22i485qr7r0wq-gnat-wrapper-16.1.0/bin/ -I- /build/gprbuild-25.0.0/gpr/src/gpr_build_util.adb
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/r53bfycnwhvh1k0lzws22i485qr7r0wq-gnat-wrapper-16.1.0/bin/ -I- /build/gprbuild-25.0.0/src/gprbuild.adb
gpr-compilation-process.adb:44:29: error: operator for type &quot;String&quot; is not declared in &quot;Env_Maps&quot;
gnatmake: &quot;/build/gprbuild-25.0.0/gpr/src/gpr-compilation-process.adb&quot; compilation error</pre>

---
### `aarch64-linux`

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
- gnat16Packages.gpr2
- gnat16Packages.gprbuild
- gnat16Packages.gprbuild-boot
- gnat16Packages.xmlada
- tests.cc-wrapper.supported

  :white_check_mark: 14 packages built:

- fastStdenv (gcc16Stdenv)
- gcc16
- gcc16.info
- gcc16.man
- gccgo16
- gccgo16.info
- gccgo16.man
- gfortran16
- gfortran16.info
- gfortran16.man
- gnat16
- gnat16.info
- gnat16.man
- tests.cc-wrapper.gccTests.gcc16Stdenv

---

Error logs: `aarch64-linux`

gnat16Packages.gprbuild-boot
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/z1i5wazq39pmk33mr98y72n2j28rd6mf-gnat-wrapper-16.1.0/bin/ -I- /build/gprbuild-25.0.0/src/gprbuild-main.adb
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/z1i5wazq39pmk33mr98y72n2j28rd6mf-gnat-wrapper-16.1.0/bin/ -I- /build/gprbuild-25.0.0/gpr/src/gpr.adb
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/z1i5wazq39pmk33mr98y72n2j28rd6mf-gnat-wrapper-16.1.0/bin/ -I- /build/gprbuild-25.0.0/gpr/src/gpr-compilation.adb
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/z1i5wazq39pmk33mr98y72n2j28rd6mf-gnat-wrapper-16.1.0/bin/ -I- /build/gprbuild-25.0.0/gpr/src/gpr-compilation-process.adb
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/z1i5wazq39pmk33mr98y72n2j28rd6mf-gnat-wrapper-16.1.0/bin/ -I- /build/gprbuild-25.0.0/gpr/src/gpr-compilation-process-waiter.adb
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/z1i5wazq39pmk33mr98y72n2j28rd6mf-gnat-wrapper-16.1.0/bin/ -I- /build/gprbuild-25.0.0/gpr/src/gpr-compilation-slave.adb
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/z1i5wazq39pmk33mr98y72n2j28rd6mf-gnat-wrapper-16.1.0/bin/ -I- /build/gprbuild-25.0.0/gpr/src/gpr-conf.adb
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/z1i5wazq39pmk33mr98y72n2j28rd6mf-gnat-wrapper-16.1.0/bin/ -I- /build/gprbuild-25.0.0/gpr/src/gpr-debug.adb
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/z1i5wazq39pmk33mr98y72n2j28rd6mf-gnat-wrapper-16.1.0/bin/ -I- /build/gprbuild-25.0.0/gpr/src/gpr-env.adb
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/z1i5wazq39pmk33mr98y72n2j28rd6mf-gnat-wrapper-16.1.0/bin/ -I- /build/gprbuild-25.0.0/gpr/src/gpr-err.adb
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/z1i5wazq39pmk33mr98y72n2j28rd6mf-gnat-wrapper-16.1.0/bin/ -I- /build/gprbuild-25.0.0/gpr/src/gpr-jobserver.adb
gcc -c -I./ -I/build/gprbuild-25.0.0/src -I/build/gprbuild-25.0.0/gpr/src -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/sax -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/dom -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/schema -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/unicode -I/nix/store/0253xs18950603qgnwd032whccb4mqyp-xmlada-25.0.0-src/input_sources -B/nix/store/z1i5wazq39pmk33mr98y72n2j28rd6mf-gnat-wrapper-16.1.0/bin/ -I- /build/gprbuild-25.0.0/gpr/src/gpr-names.adb
gpr-compilation-process.adb:44:29: error: operator for type &quot;String&quot; is not declared in &quot;Env_Maps&quot;
gnatmake: &quot;/build/gprbuild-25.0.0/gpr/src/gpr-compilation-process.adb&quot; compilation error</pre>
