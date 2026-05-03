From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.*: enable packages that build on aarch64-darwin
Date: Sun, 03 May 2026 10:50:41 +0000
Message-ID: <513246.c4365987908@nixpkgs.nixlore.dev>
In-Reply-To: <513246@nixpkgs.nixlore.dev>
References: <513246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513246#issuecomment-4365987908
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513246`
Commit: `efa0011e66ebe505ed18ab5bce9b3e298f375e3d`

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 12 packages failed to build:

- haskellPackages.eventlog-live-otelcol
- haskellPackages.eventlog-live-otelcol.doc
- haskellPackages.gi-adwaita
- haskellPackages.gi-adwaita.doc
- haskellPackages.hw-ip
- haskellPackages.hw-streams
- haskellPackages.hw-streams.doc
- haskellPackages.sensei
- haskellPackages.sensei.doc
- libdbusmenu-gtk2
- quassel
- quasselClient

  :white_check_mark: 94 packages built:

- haskell.package-list
- haskellPackages.FTGL
- haskellPackages.FTGL.doc
- haskellPackages.SDL-mixer
- haskellPackages.SDL-mixer.data
- haskellPackages.SDL-mixer.doc
- haskellPackages.SDL-mpeg
- haskellPackages.SDL-mpeg.data
- haskellPackages.SDL-mpeg.doc
- haskellPackages.VulkanMemoryAllocator
- haskellPackages.VulkanMemoryAllocator.doc
- haskellPackages.bindings-sane
- haskellPackages.bindings-sane.doc
- haskellPackages.bits-extra
- haskellPackages.bits-extra.doc
- haskellPackages.cpuid
- haskellPackages.cpuid.doc
- haskellPackages.cpython
- haskellPackages.cpython.doc
- haskellPackages.crc32c
- haskellPackages.crc32c.doc
- haskellPackages.gbnet-hs
- haskellPackages.gbnet-hs.doc
- haskellPackages.ghcjs-base
- haskellPackages.ghcjs-base.doc
- haskellPackages.ghcjs-dom-javascript
- haskellPackages.ghcjs-dom-javascript.doc
- haskellPackages.gi-dbusmenu
- haskellPackages.gi-dbusmenu.doc
- haskellPackages.gi-dbusmenugtk3
- haskellPackages.gi-dbusmenugtk3.doc
- haskellPackages.gi-ggit
- haskellPackages.gi-ggit.doc
- haskellPackages.gi-vte
- haskellPackages.gi-vte.doc
- haskellPackages.gl
- haskellPackages.gl.doc
- haskellPackages.gnome-keyring
- haskellPackages.gnome-keyring.doc
- haskellPackages.grapesy
- haskellPackages.grapesy.data
- haskellPackages.grapesy.doc
- haskellPackages.grpc-spec
- haskellPackages.grpc-spec.doc
- haskellPackages.h-raylib
- haskellPackages.h-raylib.data
- haskellPackages.h-raylib.doc
- haskellPackages.hw-bits
- haskellPackages.hw-bits.doc
- haskellPackages.hw-int
- haskellPackages.hw-int.doc
- haskellPackages.libmodbus
- haskellPackages.libmodbus.doc
- haskellPackages.miso-examples
- haskellPackages.miso-examples.doc
- haskellPackages.mpi-hs
- haskellPackages.mpi-hs-binary
- haskellPackages.mpi-hs-binary.doc
- haskellPackages.mpi-hs-cereal
- haskellPackages.mpi-hs-cereal.doc
- haskellPackages.mpi-hs.doc
- haskellPackages.notifications-tray-icon
- haskellPackages.notifications-tray-icon.data
- haskellPackages.notifications-tray-icon.doc
- haskellPackages.pam
- haskellPackages.pam.doc
- haskellPackages.rtlsdr
- haskellPackages.rtlsdr.doc
- haskellPackages.sdl2-mixer
- haskellPackages.sdl2-mixer.doc
- haskellPackages.sdl2-ttf
- haskellPackages.sdl2-ttf.doc
- haskellPackages.snappy-c
- haskellPackages.snappy-c.doc
- haskellPackages.sym
- haskellPackages.sym-plot
- haskellPackages.sym-plot.doc
- haskellPackages.sym.doc
- haskellPackages.vrpn
- haskellPackages.vrpn.doc
- haskellPackages.vulkan
- haskellPackages.vulkan-utils
- haskellPackages.vulkan-utils.doc
- haskellPackages.vulkan.doc
- haskellPackages.wlsunset-sni
- haskellPackages.wlsunset-sni.doc
- haskellPackages.xgboost-haskell
- haskellPackages.xgboost-haskell.doc
- libdbusmenu
- libdbusmenu-gtk3
- libgit2-glib
- libgit2-glib.dev
- libgit2-glib.devdoc
- snixembed

---

Error logs: `aarch64-darwin`

haskellPackages.eventlog-live-otelcol
<pre>Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: compileBuildDriverPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;compileBuildDriverPhase&quot;}
setupCompileFlags: -package-db=/nix/var/nix/builds/nix-91567-2104856228/tmp.RJyuK3pZUR/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /nix/var/nix/builds/nix-91567-2104856228/tmp.RJyuK3pZUR/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
configureFlags: --verbose --prefix=/nix/store/fhxjxk4dz58xrmixd0ji8bwqf6gq7ly5-eventlog-live-otelcol-0.5.0.0 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/2jxw22y0dkw4p3gv25mg0mlk219qka1l-eventlog-live-otelcol-0.5.0.0-doc/share/doc/eventlog-live-otelcol-0.5.0.0 --with-gcc=clang --package-db=/nix/var/nix/builds/nix-91567-2104856228/tmp.RJyuK3pZUR/package.conf.d --ghc-option=-j2 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --disable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/8ya1xxf60qvzwa6cqajr8pzg1hqnvxcz-ncurses-6.6/lib --extra-lib-dirs=/nix/store/x23jq8vm649pchhxdsdhyrwiqpa9q2ig-libffi-40/lib --extra-lib-dirs=/nix/store/hk9kjbpqsddc5b1iidjf8rlb196jhcvm-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/xvmhkpvfvmy4sfdkqwg9inq3qkpnx81b-libiconv-109.100.2/lib --extra-include-dirs=/nix/store/15fc6b3pbi1rq7lpwrbyic8qzlqqkvw0-libcxx-20.1.0+apple-sdk-26.0/include --extra-lib-dirs=/nix/store/15fc6b3pbi1rq7lpwrbyic8qzlqqkvw0-libcxx-20.1.0+apple-sdk-26.0/lib --extra-include-dirs=/nix/store/k4wwcnx04jppw5zc64s88h9b6f84pkwx-compiler-rt-libc-21.1.8-dev/include --extra-lib-dirs=/nix/store/3ph0blg14d19bwrkwv0m39msv18fd4kq-compiler-rt-libc-21.1.8/lib --extra-include-dirs=/nix/store/3bg9vly81n5485kk4fax49qrjglnl87n-libiconv-109.100.2-dev/include --extra-lib-dirs=/nix/store/xvmhkpvfvmy4sfdkqwg9inq3qkpnx81b-libiconv-109.100.2/lib --extra-include-dirs=/nix/store/7nw1h3riz3zp54kl68wixdz5h1npshr3-libresolv-91-dev/include --extra-lib-dirs=/nix/store/saq1lz2nzryx8p9hvl72yws5hb137wwh-libresolv-91/lib --extra-include-dirs=/nix/store/p1gy09nkzy2jmzh2rbpm0nnmzgsnf613-libsbuf-14.1.0-dev/include --extra-lib-dirs=/nix/store/2ynaxndxff0xj75iq38f5fibbkr2z4jf-libsbuf-14.1.0/lib --extra-lib-dirs=/nix/store/m6sa2abyrx4alvwdvi1plc3kdhnv2g1x-libutil-72/lib
Using Parsec parser
Configuring eventlog-live-otelcol-0.5.0.0...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    hs-opentelemetry-otlp &gt;=0.1.0 &amp;&amp; &lt;0.2
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-f7a0:Distribution.Simple.Configure
</pre>

haskellPackages.hw-ip
<pre>@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Replace Cabal file with edited version from mirror://hackage/hw-ip-2.4.2.1/revision/3.cabal.
Running phase: compileBuildDriverPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;compileBuildDriverPhase&quot;}
setupCompileFlags: -package-db=/nix/var/nix/builds/nix-72328-4216962818/tmp.gtGqdsVkB4/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /nix/var/nix/builds/nix-72328-4216962818/tmp.gtGqdsVkB4/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
configureFlags: --verbose --prefix=/nix/store/zfr2ln2xys04hr7hpcgp2x9bd9af2x5z-hw-ip-2.4.2.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --with-gcc=clang --package-db=/nix/var/nix/builds/nix-72328-4216962818/tmp.gtGqdsVkB4/package.conf.d --ghc-option=-j2 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --disable-split-sections --enable-library-stripping --enable-executable-stripping --extra-lib-dirs=/nix/store/8ya1xxf60qvzwa6cqajr8pzg1hqnvxcz-ncurses-6.6/lib --extra-lib-dirs=/nix/store/x23jq8vm649pchhxdsdhyrwiqpa9q2ig-libffi-40/lib --extra-lib-dirs=/nix/store/hk9kjbpqsddc5b1iidjf8rlb196jhcvm-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/xvmhkpvfvmy4sfdkqwg9inq3qkpnx81b-libiconv-109.100.2/lib --extra-include-dirs=/nix/store/15fc6b3pbi1rq7lpwrbyic8qzlqqkvw0-libcxx-20.1.0+apple-sdk-26.0/include --extra-lib-dirs=/nix/store/15fc6b3pbi1rq7lpwrbyic8qzlqqkvw0-libcxx-20.1.0+apple-sdk-26.0/lib --extra-include-dirs=/nix/store/k4wwcnx04jppw5zc64s88h9b6f84pkwx-compiler-rt-libc-21.1.8-dev/include --extra-lib-dirs=/nix/store/3ph0blg14d19bwrkwv0m39msv18fd4kq-compiler-rt-libc-21.1.8/lib --extra-lib-dirs=/nix/store/g0w2c7rhzmr1i13g8v39wkw6468fswbm-ghc-9.10.3/lib --extra-include-dirs=/nix/store/3bg9vly81n5485kk4fax49qrjglnl87n-libiconv-109.100.2-dev/include --extra-lib-dirs=/nix/store/xvmhkpvfvmy4sfdkqwg9inq3qkpnx81b-libiconv-109.100.2/lib --extra-include-dirs=/nix/store/7nw1h3riz3zp54kl68wixdz5h1npshr3-libresolv-91-dev/include --extra-lib-dirs=/nix/store/saq1lz2nzryx8p9hvl72yws5hb137wwh-libresolv-91/lib --extra-include-dirs=/nix/store/p1gy09nkzy2jmzh2rbpm0nnmzgsnf613-libsbuf-14.1.0-dev/include --extra-lib-dirs=/nix/store/2ynaxndxff0xj75iq38f5fibbkr2z4jf-libsbuf-14.1.0/lib --extra-lib-dirs=/nix/store/m6sa2abyrx4alvwdvi1plc3kdhnv2g1x-libutil-72/lib
Using Parsec parser
Configuring hw-ip-2.4.2.1...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    doctest &gt;=0.16.2 &amp;&amp; &lt;0.23
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-f7a0:Distribution.Simple.Configure
</pre>

haskellPackages.hw-streams
<pre>Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: compileBuildDriverPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;compileBuildDriverPhase&quot;}
setupCompileFlags: -package-db=/nix/var/nix/builds/nix-72324-1739434638/tmp.oem0x5lBjX/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( Setup.hs, /nix/var/nix/builds/nix-72324-1739434638/tmp.oem0x5lBjX/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
configureFlags: --verbose --prefix=/nix/store/l71d9c3zd9j0wr6b9gs4xg9h654nfi14-hw-streams-0.0.1.1 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/z2ahbnr8n4cc35gii1cwwfclcfcri1ss-hw-streams-0.0.1.1-doc/share/doc/hw-streams-0.0.1.1 --with-gcc=clang --package-db=/nix/var/nix/builds/nix-72324-1739434638/tmp.oem0x5lBjX/package.conf.d --ghc-option=-j2 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --disable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/8ya1xxf60qvzwa6cqajr8pzg1hqnvxcz-ncurses-6.6/lib --extra-lib-dirs=/nix/store/x23jq8vm649pchhxdsdhyrwiqpa9q2ig-libffi-40/lib --extra-lib-dirs=/nix/store/hk9kjbpqsddc5b1iidjf8rlb196jhcvm-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/xvmhkpvfvmy4sfdkqwg9inq3qkpnx81b-libiconv-109.100.2/lib --extra-include-dirs=/nix/store/15fc6b3pbi1rq7lpwrbyic8qzlqqkvw0-libcxx-20.1.0+apple-sdk-26.0/include --extra-lib-dirs=/nix/store/15fc6b3pbi1rq7lpwrbyic8qzlqqkvw0-libcxx-20.1.0+apple-sdk-26.0/lib --extra-include-dirs=/nix/store/k4wwcnx04jppw5zc64s88h9b6f84pkwx-compiler-rt-libc-21.1.8-dev/include --extra-lib-dirs=/nix/store/3ph0blg14d19bwrkwv0m39msv18fd4kq-compiler-rt-libc-21.1.8/lib --extra-lib-dirs=/nix/store/g0w2c7rhzmr1i13g8v39wkw6468fswbm-ghc-9.10.3/lib --extra-include-dirs=/nix/store/3bg9vly81n5485kk4fax49qrjglnl87n-libiconv-109.100.2-dev/include --extra-lib-dirs=/nix/store/xvmhkpvfvmy4sfdkqwg9inq3qkpnx81b-libiconv-109.100.2/lib --extra-include-dirs=/nix/store/7nw1h3riz3zp54kl68wixdz5h1npshr3-libresolv-91-dev/include --extra-lib-dirs=/nix/store/saq1lz2nzryx8p9hvl72yws5hb137wwh-libresolv-91/lib --extra-include-dirs=/nix/store/p1gy09nkzy2jmzh2rbpm0nnmzgsnf613-libsbuf-14.1.0-dev/include --extra-lib-dirs=/nix/store/2ynaxndxff0xj75iq38f5fibbkr2z4jf-libsbuf-14.1.0/lib --extra-lib-dirs=/nix/store/m6sa2abyrx4alvwdvi1plc3kdhnv2g1x-libutil-72/lib
Using Parsec parser
Configuring hw-streams-0.0.1.1...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    QuickCheck &gt;=2.10 &amp;&amp; &lt;2.15, ghc-prim &gt;=0.4 &amp;&amp; &lt;0.12
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-f7a0:Distribution.Simple.Configure
</pre>

libdbusmenu-gtk2
<pre>/nix/store/pgjxyxc1f5ldbyv552jj3ay96ah0dwjm-glib-2.86.3-dev/include/glib-2.0/glib/glib-visibility.h:656:45: note: expanded from macro &#x27;GLIB_DEPRECATED_TYPE_IN_2_62_FOR&#x27;
  656 | #define GLIB_DEPRECATED_TYPE_IN_2_62_FOR(f) GLIB_DEPRECATED_TYPE_FOR (f)
      |                                             ^
/nix/store/pgjxyxc1f5ldbyv552jj3ay96ah0dwjm-glib-2.86.3-dev/include/glib-2.0/glib/gmacros.h:1329:37: note: expanded from macro &#x27;GLIB_DEPRECATED_TYPE_FOR&#x27;
 1329 | #define GLIB_DEPRECATED_TYPE_FOR(f) G_DEPRECATED_FOR(f)
      |                                     ^
/nix/store/pgjxyxc1f5ldbyv552jj3ay96ah0dwjm-glib-2.86.3-dev/include/glib-2.0/glib/gmacros.h:1277:44: note: expanded from macro &#x27;G_DEPRECATED_FOR&#x27;
 1277 | #define G_DEPRECATED_FOR(f) __attribute__((__deprecated__(&quot;Use &#x27;&quot; #f &quot;&#x27; instead&quot;)))
      |                                            ^
2 warnings generated.
  CCLD     libdbusmenu-gtk.la
  GISCAN   DbusmenuGtk-0.4.gir
Couldn&#x27;t find include &#x27;Gtk-2.0.gir&#x27; (search path: &#x27;[&#x27;.&#x27;, &#x27;../libdbusmenu-glib&#x27;, &#x27;/nix/store/pha3ch9sniqhci73j7f840hz1x1qi6vj-vala-0.56.18/share/gir-1.0&#x27;, &#x27;/nix/store/7693fhfqg2hddwl3kbbpinrdqdp71nq2-pkg-config-wrapper-0.29.2/share/gir-1.0&#x27;, &#x27;/nix/store/f7sq726jrdbc6ik6bhhb9aa3kp7478cl-intltool-0.51.0/share/gir-1.0&#x27;, &#x27;/nix/store/y232hw0pamh3zsmjf8ilfyq2ichnzv6q-gettext-1.0/share/gir-1.0&#x27;, &#x27;/nix/store/qyym6bhvxhhxjbqhsl5xjk6w3hvcal8c-perl5.42.0-libwww-perl-6.72/share/gir-1.0&#x27;, &#x27;/nix/store/g2p7g4hycrxg7rv7nx2qrwchjdllvwrp-gobject-introspection-wrapped-1.86.0-dev/share/gir-1.0&#x27;, &#x27;/nix/store/pgjxyxc1f5ldbyv552jj3ay96ah0dwjm-glib-2.86.3-dev/share/gir-1.0&#x27;, &#x27;/nix/store/70mlrvqbsfkh41y2vwdqz6z5y357g2as-zlib-1.3.2-dev/share/gir-1.0&#x27;, &#x27;/nix/store/5xsgmqydvmfj1cafcv32pyf2mvm0ix89-zlib-1.3.2/share/gir-1.0&#x27;, &#x27;/nix/store/xvmhkpvfvmy4sfdkqwg9inq3qkpnx81b-libiconv-109.100.2/share/gir-1.0&#x27;, &#x27;/nix/store/fgyhsnrlhsya4lpfmlhp0c6ngbn1xgl8-glib-2.86.3-bin/share/gir-1.0&#x27;, &#x27;/nix/store/02ir08slrmc29zk4jjhzw6ljiyj9f54x-glib-2.86.3/share/gir-1.0&#x27;, &#x27;/nix/store/pha3ch9sniqhci73j7f840hz1x1qi6vj-vala-0.56.18/share/gir-1.0&#x27;, &#x27;/nix/store/g2p7g4hycrxg7rv7nx2qrwchjdllvwrp-gobject-introspection-wrapped-1.86.0-dev/share/gir-1.0&#x27;, &#x27;/nix/store/pgjxyxc1f5ldbyv552jj3ay96ah0dwjm-glib-2.86.3-dev/share/gir-1.0&#x27;, &#x27;/nix/store/9hvyfjm2lxgypqdnggnk7f8z7f6cg915-gobject-introspection-1.86.0-dev/share/gir-1.0&#x27;, &#x27;/nix/store/f9xyk7rbcwd9n5v43i3va5bjmmpg3ywa-json-glib-1.10.8-dev/share/gir-1.0&#x27;, &#x27;/nix/store/ja358mir9d047py2yjqypmkzg29nkmda-at-spi2-core-2.58.3-dev/share/gir-1.0&#x27;, &#x27;/nix/store/y59i409zrd5slp3v0qs45kx5y536z9mn-gdk-pixbuf-2.44.5-dev/share/gir-1.0&#x27;, &#x27;/nix/store/37d0y6d8nhd303g0p22qa7ip47bmwm09-pango-1.57.0-dev/share/gir-1.0&#x27;, &#x27;/nix/store/bvd3aj02r5rzwi4c19zg9lkv489hvlca-harfbuzz-12.3.0-dev/share/gir-1.0&#x27;, &#x27;/nix/store/9hvyfjm2lxgypqdnggnk7f8z7f6cg915-gobject-introspection-1.86.0-dev/share/gir-1.0&#x27;, &#x27;/nix/store/9hvyfjm2lxgypqdnggnk7f8z7f6cg915-gobject-introspection-1.86.0-dev/share/gir-1.0&#x27;, &#x27;/usr/share/gir-1.0&#x27;]&#x27;)
make[3]: *** [/nix/store/9hvyfjm2lxgypqdnggnk7f8z7f6cg915-gobject-introspection-1.86.0-dev/share/gobject-introspection-1.0/Makefile.introspection:159: DbusmenuGtk-0.4.gir] Error 1
make[3]: Leaving directory &#x27;/nix/var/nix/builds/nix-16736-27186719/libdbusmenu-16.04.0/libdbusmenu-gtk&#x27;
make[2]: *** [Makefile:580: all] Error 2
make[2]: Leaving directory &#x27;/nix/var/nix/builds/nix-16736-27186719/libdbusmenu-16.04.0/libdbusmenu-gtk&#x27;
make[1]: *** [Makefile:486: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-16736-27186719/libdbusmenu-16.04.0&#x27;
make: *** [Makefile:417: all] Error 2</pre>
