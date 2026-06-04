From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [26.05] haskellPackgas.hakyll: 4.16.8.0 -> 4.17.0.0
Date: Thu, 04 Jun 2026 14:21:09 +0000
Message-ID: <527962.c4623025980@nixpkgs.nixlore.dev>
In-Reply-To: <527962@nixpkgs.nixlore.dev>
References: <527962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527962#issuecomment-4623025980
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 527962`
Commit: `a2d03c10c46ce1bf3fd470d01da8104186a33ac1`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- haskellPackages.hakyll-filestore
- haskellPackages.hakyll-filestore.doc

  :white_check_mark: 19 packages built:

- haskell.package-list
- haskellPackages.hakyll
- haskellPackages.hakyll-alectryon
- haskellPackages.hakyll-alectryon.doc
- haskellPackages.hakyll-contrib-hyphenation
- haskellPackages.hakyll-contrib-hyphenation.doc
- haskellPackages.hakyll-favicon
- haskellPackages.hakyll-favicon.doc
- haskellPackages.hakyll-images
- haskellPackages.hakyll-images.data
- haskellPackages.hakyll-images.doc
- haskellPackages.hakyll-sass
- haskellPackages.hakyll-sass.doc
- haskellPackages.hakyll-shakespeare
- haskellPackages.hakyll-shakespeare.doc
- haskellPackages.hakyll-shortcut-links
- haskellPackages.hakyll-shortcut-links.doc
- haskellPackages.hakyll.data
- haskellPackages.hakyll.doc

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- haskellPackages.hakyll-filestore
- haskellPackages.hakyll-filestore.doc

  :white_check_mark: 19 packages built:

- haskell.package-list
- haskellPackages.hakyll
- haskellPackages.hakyll-alectryon
- haskellPackages.hakyll-alectryon.doc
- haskellPackages.hakyll-contrib-hyphenation
- haskellPackages.hakyll-contrib-hyphenation.doc
- haskellPackages.hakyll-favicon
- haskellPackages.hakyll-favicon.doc
- haskellPackages.hakyll-images
- haskellPackages.hakyll-images.data
- haskellPackages.hakyll-images.doc
- haskellPackages.hakyll-sass
- haskellPackages.hakyll-sass.doc
- haskellPackages.hakyll-shakespeare
- haskellPackages.hakyll-shakespeare.doc
- haskellPackages.hakyll-shortcut-links
- haskellPackages.hakyll-shortcut-links.doc
- haskellPackages.hakyll.data
- haskellPackages.hakyll.doc

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- haskellPackages.hakyll-filestore
- haskellPackages.hakyll-filestore.doc

  :white_check_mark: 19 packages built:

- haskell.package-list
- haskellPackages.hakyll
- haskellPackages.hakyll-alectryon
- haskellPackages.hakyll-alectryon.doc
- haskellPackages.hakyll-contrib-hyphenation
- haskellPackages.hakyll-contrib-hyphenation.doc
- haskellPackages.hakyll-favicon
- haskellPackages.hakyll-favicon.doc
- haskellPackages.hakyll-images
- haskellPackages.hakyll-images.data
- haskellPackages.hakyll-images.doc
- haskellPackages.hakyll-sass
- haskellPackages.hakyll-sass.doc
- haskellPackages.hakyll-shakespeare
- haskellPackages.hakyll-shakespeare.doc
- haskellPackages.hakyll-shortcut-links
- haskellPackages.hakyll-shortcut-links.doc
- haskellPackages.hakyll.data
- haskellPackages.hakyll.doc

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- haskellPackages.hakyll-filestore
- haskellPackages.hakyll-filestore.doc

  :white_check_mark: 19 packages built:

- haskell.package-list
- haskellPackages.hakyll
- haskellPackages.hakyll-alectryon
- haskellPackages.hakyll-alectryon.doc
- haskellPackages.hakyll-contrib-hyphenation
- haskellPackages.hakyll-contrib-hyphenation.doc
- haskellPackages.hakyll-favicon
- haskellPackages.hakyll-favicon.doc
- haskellPackages.hakyll-images
- haskellPackages.hakyll-images.data
- haskellPackages.hakyll-images.doc
- haskellPackages.hakyll-sass
- haskellPackages.hakyll-sass.doc
- haskellPackages.hakyll-shakespeare
- haskellPackages.hakyll-shakespeare.doc
- haskellPackages.hakyll-shortcut-links
- haskellPackages.hakyll-shortcut-links.doc
- haskellPackages.hakyll.data
- haskellPackages.hakyll.doc

---

Error logs: `x86_64-linux`

haskellPackages.hakyll-filestore
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: compileBuildDriverPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;compileBuildDriverPhase&quot; }
setupCompileFlags: -package-db=/build/tmp.5k9CiyRkH2/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.5k9CiyRkH2/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
configureFlags: --verbose --prefix=/nix/store/zvv26lyg7acjs51pmhz4lxvsjwyavg9i-hakyll-filestore-0.1.12 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/d5f5hlvaryzgjx0ldyhb5cn151qs0wxq-hakyll-filestore-0.1.12-doc/share/doc/hakyll-filestore-0.1.12 --with-gcc=gcc --package-db=/build/tmp.5k9CiyRkH2/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/wl2nw5l4x4dg6kclbgpq7v9212i1s6cy-ncurses-6.6/lib --extra-lib-dirs=/nix/store/2zs4bbi72plfm8j6zxf1js4f3yc4yzwy-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/qhmqdg27kcrlkl8ida6d5hiacw0y8d21-elfutils-0.194/lib --extra-lib-dirs=/nix/store/y56aqb1m3y5davn6hsv4jfbml78qw4mv-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/wjfhh11sfcdf97mvg7hbxickybxzk850-numactl-2.0.18/lib
Using Parsec parser
Configuring hakyll-filestore-0.1.12...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    hakyll &gt;=4.7 &amp;&amp; &lt;4.17
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-41d0:Distribution.Simple.Configure
</pre>

---

Error logs: `aarch64-linux`

haskellPackages.hakyll-filestore
<pre>Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: compileBuildDriverPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;compileBuildDriverPhase&quot;}
setupCompileFlags: -package-db=/build/tmp.wMFhXKrTOO/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /build/tmp.wMFhXKrTOO/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
configureFlags: --verbose --prefix=/nix/store/r5lkm0lwji98p4h3z5sgg0f26gkvl2gv-hakyll-filestore-0.1.12 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/i04l5vrq7sngz3m3kzqzgqipc3l4xmz9-hakyll-filestore-0.1.12-doc/share/doc/hakyll-filestore-0.1.12 --with-gcc=gcc --package-db=/build/tmp.wMFhXKrTOO/package.conf.d --ghc-option=-j16 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --enable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/j6c6n720jqyyiavcldg0bpf5p870ba6l-ncurses-6.6/lib --extra-lib-dirs=/nix/store/c8agvk09xi1z86vb0kb1f3lkcwdymsca-libffi-3.5.2/lib --extra-lib-dirs=/nix/store/58rdnap8rax20bz15m1p70ckch1rb3b7-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/l53pw9k3aj1srr0rqw931rngw29wlcgs-numactl-2.0.18/lib
Using Parsec parser
Configuring hakyll-filestore-0.1.12...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    hakyll &gt;=4.7 &amp;&amp; &lt;4.17
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-21b0:Distribution.Simple.Configure
</pre>

---

Error logs: `x86_64-darwin`

haskellPackages.hakyll-filestore
<pre>source root is hakyll-filestore-0.1.12
setting SOURCE_DATE_EPOCH to timestamp 1000000000 of file &quot;hakyll-filestore-0.1.12/src/Hakyll/FileStore/Mercurial/Context.hs&quot;
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: compileBuildDriverPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;compileBuildDriverPhase&quot;}
setupCompileFlags: -package-db=/nix/var/nix/builds/nix-1799-3984751182/tmp.Of8aMmNfLp/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /nix/var/nix/builds/nix-1799-3984751182/tmp.Of8aMmNfLp/Main.o )
[2 of 2] Linking Setup
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
configureFlags: --verbose --prefix=/nix/store/v0jg96fwsp2rdj6l1hnxwr3my4vvs02a-hakyll-filestore-0.1.12 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/akdmsvb7x7wizmnb34rfigiqz3w035bn-hakyll-filestore-0.1.12-doc/share/doc/hakyll-filestore-0.1.12 --with-gcc=clang --package-db=/nix/var/nix/builds/nix-1799-3984751182/tmp.Of8aMmNfLp/package.conf.d --ghc-option=-j2 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --disable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/7z5hlysrvd7vk9laiggmy9dj7y25c8jc-ncurses-6.6/lib --extra-lib-dirs=/nix/store/7vqiqcnylavl3g3p8xlpvcfhmgz753bx-libffi-40/lib --extra-lib-dirs=/nix/store/4qry7dy7zhrfcswmip1y1vj7gd0jiqd6-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/jk7dsfjs2i6d1jgchzxlv8083dhl20rh-libiconv-113/lib --extra-include-dirs=/nix/store/h28z2rfy0mq7szq17sdw2asxzhhbs9bz-libcxx-21.1.6+apple-sdk-26.4/include --extra-lib-dirs=/nix/store/h28z2rfy0mq7szq17sdw2asxzhhbs9bz-libcxx-21.1.6+apple-sdk-26.4/lib --extra-include-dirs=/nix/store/p7jzyfiyl5gycswvyp7bm64yms2qs1wv-compiler-rt-libc-21.1.8-dev/include --extra-lib-dirs=/nix/store/wkygr1a8khvj7x2shzyvbdfm76iyy9q0-compiler-rt-libc-21.1.8/lib --extra-include-dirs=/nix/store/83s6182rp2zxm4zr673g9i6vqahcfq5d-libiconv-113-dev/include --extra-lib-dirs=/nix/store/jk7dsfjs2i6d1jgchzxlv8083dhl20rh-libiconv-113/lib --extra-include-dirs=/nix/store/z3r98nasi4y281ib58z9vn1hinvqvd5p-libresolv-93-dev/include --extra-lib-dirs=/nix/store/pspb88jhff838h6dadfr5415cavazc3m-libresolv-93/lib --extra-include-dirs=/nix/store/98p6lqip58rj2j4knyfd8vli7y2ngp0d-libsbuf-14.1.0-dev/include --extra-lib-dirs=/nix/store/hz8fj3ghpwifpwb3qif5bwqcilynh7vw-libsbuf-14.1.0/lib --extra-lib-dirs=/nix/store/r95vfr4pv5aik7i0x3wxknki4xg6npkm-libutil-73/lib --extra-lib-dirs=/nix/store/cawzx0h9xc8pzz7akxc92kgwxfc8pacn-Csu-88/lib
Using Parsec parser
Configuring hakyll-filestore-0.1.12...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    hakyll &gt;=4.7 &amp;&amp; &lt;4.17
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-df8a:Distribution.Simple.Configure
</pre>

---

Error logs: `aarch64-darwin`

haskellPackages.hakyll-filestore
<pre>Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: compileBuildDriverPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;compileBuildDriverPhase&quot;}
setupCompileFlags: -package-db=/nix/var/nix/builds/nix-79446-2245506455/tmp.hXaNzrX0Fr/setup-package.conf.d -threaded
[1 of 2] Compiling Main             ( /nix/store/4mdp8nhyfddh7bllbi7xszz7k9955n79-Setup.hs, /nix/var/nix/builds/nix-79446-2245506455/tmp.hXaNzrX0Fr/Main.o )
[2 of 2] Linking Setup
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
configureFlags: --verbose --prefix=/nix/store/96ryfmg34f2gqi05nn09arjfjwgn37pz-hakyll-filestore-0.1.12 --libdir=$prefix/lib/$compiler/lib --libsubdir=$abi/$libname --docdir=/nix/store/p6hjrjvqc3smcxdkkxgsspsnki3wqj5h-hakyll-filestore-0.1.12-doc/share/doc/hakyll-filestore-0.1.12 --with-gcc=clang --package-db=/nix/var/nix/builds/nix-79446-2245506455/tmp.hXaNzrX0Fr/package.conf.d --ghc-option=-j2 --ghc-option=+RTS --ghc-option=-A64M --ghc-option=-RTS --enable-library-profiling --profiling-detail=exported-functions --disable-profiling --enable-shared --disable-coverage --enable-static --disable-executable-dynamic --enable-tests --disable-benchmarks --enable-library-vanilla --disable-library-for-ghci --disable-split-sections --enable-library-stripping --enable-executable-stripping --ghc-option=-haddock --extra-lib-dirs=/nix/store/7r160i3gca967vnnsx9qkazinqhsqrxp-ncurses-6.6/lib --extra-lib-dirs=/nix/store/f0afx0r5bzvk3gdf8bdh4fssl0p75m1k-libffi-40/lib --extra-lib-dirs=/nix/store/vbfjrppkj89nzlb861xsr5k5zfsq60xp-gmp-with-cxx-6.3.0/lib --extra-lib-dirs=/nix/store/wjb6smwmv8cynnr776j01kjjzdks1863-libiconv-113/lib --extra-include-dirs=/nix/store/i37q3dpd0wqclijpx1wspig9nf8waj4x-libcxx-21.1.6+apple-sdk-26.4/include --extra-lib-dirs=/nix/store/i37q3dpd0wqclijpx1wspig9nf8waj4x-libcxx-21.1.6+apple-sdk-26.4/lib --extra-include-dirs=/nix/store/qg5wnjpr27gvwwpcv5bi7ssc38p2nrf2-compiler-rt-libc-21.1.8-dev/include --extra-lib-dirs=/nix/store/yxlbgn6b68633wi1y36gflf0qr5naz0v-compiler-rt-libc-21.1.8/lib --extra-include-dirs=/nix/store/zy85gk6dd29slqgs1i7xclvkgvhydgxg-libiconv-113-dev/include --extra-lib-dirs=/nix/store/wjb6smwmv8cynnr776j01kjjzdks1863-libiconv-113/lib --extra-include-dirs=/nix/store/vcac1sln6n4qsf7a96758kr1y9r5nzf7-libresolv-93-dev/include --extra-lib-dirs=/nix/store/p4lp3xq4imd1qzqh08x8vcq2zfhi7rca-libresolv-93/lib --extra-include-dirs=/nix/store/395mclyn4inz8fip5ziajhbn3x9kp41i-libsbuf-14.1.0-dev/include --extra-lib-dirs=/nix/store/3r9in20wx4a44zsl9w4zrj0bvhbaylk8-libsbuf-14.1.0/lib --extra-lib-dirs=/nix/store/rc9xga34lhavrc95lfbpmcvln61z2s7v-libutil-73/lib
Using Parsec parser
Configuring hakyll-filestore-0.1.12...
Error: [Cabal-8010]
Encountered missing or private dependencies:
    hakyll &gt;=4.7 &amp;&amp; &lt;4.17
CallStack (from HasCallStack):
  dieWithException, called at libraries/Cabal/Cabal/src/Distribution/Simple/Configure.hs:1457:11 in Cabal-3.12.1.0-7885:Distribution.Simple.Configure
</pre>
