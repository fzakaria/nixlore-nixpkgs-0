From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supernovas: init at 1.5.0
Date: Fri, 29 Aug 2025 03:32:16 +0000
Message-ID: <437400.c3235602653@nixpkgs.nixlore.dev>
In-Reply-To: <437400@nixpkgs.nixlore.dev>
References: <437400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437400#issuecomment-3235602653
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 437400`
Commit: [`9dd92e41106d377f21a261ac0ca500806d809bea`](https://github.com/NixOS/nixpkgs/commit/9dd92e41106d377f21a261ac0ca500806d809bea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9dd92e41106d377f21a261ac0ca500806d809bea..pull/437400/head))
Merge: [`7fa4f72dad404eea77028275f553d757e7d3c31f`](https://github.com/NixOS/nixpkgs/commit/7fa4f72dad404eea77028275f553d757e7d3c31f)

Logs: https://github.com/Iamanaws/nixpkgs-review-gha/actions/runs/17313709800

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- supernovas

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- supernovas

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- supernovas

---

Error logs: `x86_64-darwin`

supernovas
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/5gcf7i0s7p2i9w52rjr9m7b2mghvc2rx-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/qcy443gcdq9a5x7lqi2js0bsdmaks77y-bash-5.3p3/bin/bash
which: no ldconfig in (/nix/store/a1bgawmhzc80g78941xr0f0ba37514l2-clang-wrapper-19.1.7/bin:/nix/store/25lj53ylibs00w72sa3bnapn6qv73vaq-clang-19.1.7/bin:/nix/store/4419xj3qgn8ir8qigdk5vmbf2gfkfa8x-coreutils-9.7/bin:/nix/store/kc9y5xflxl0ggmsxzsnhdgdpmffkgw6x-cctools-binutils-darwin-wrapper-1010.6/bin:/nix/store/i9mixba1994pvvac743p24rbvn7phhq8-cctools-binutils-darwin-1010.6/bin:/nix/store/axn4gy95fp9ihw21s7j7vs05ja6hcpml-xcbuild-0.1.1-unstable-2019-11-20-xcrun/bin:/nix/store/884gns60z8vjb4r67s0jqpfs2ms43ds9-which-2.23/bin:/nix/store/c35qnqp2w3nzcz14xhz9fvrs8xlghv97-libiconv-109/bin:/nix/store/4419xj3qgn8ir8qigdk5vmbf2gfkfa8x-coreutils-9.7/bin:/nix/store/dy362qhfnbwpmgl2640ais7c8l96m36j-findutils-4.10.0/bin:/nix/store/qljc0pg7a1892rkyr067jkgnwklq7msx-diffutils-3.12/bin:/nix/store/yps6adxhn723bfh2nzjiqj5v8kg6x56p-gnused-4.9/bin:/nix/store/js0k9pjw7hs7bcmpqk1z9ic7alng57pp-gnugrep-3.12/bin:/nix/store/jk41c12k87g2rjzvp8rd2wqyrjlpb9k8-gawk-5.3.2/bin:/nix/store/zpdnx6afg2l6ax80kh1zardbcvdmx66f-gnutar-1.35/bin:/nix/store/vz9r3lpbaxwap29kixvns0md9cqsccm2-gzip-1.14/bin:/nix/store/x7sym33nkfldh17vsxdrr1r2059p2xwv-bzip2-1.0.8-bin/bin:/nix/store/9skp0bwibcghf7ba5n5q6aqwgb161i9k-gnumake-4.4.1/bin:/nix/store/qcy443gcdq9a5x7lqi2js0bsdmaks77y-bash-5.3p3/bin:/nix/store/lia0hak1r4ksr6940d7ba4dbvhnhxhq2-patch-2.8/bin:/nix/store/0f7n9zh00yly71ri3aiy19pp1sh133ax-xz-5.8.1-bin/bin:/nix/store/y357ras1saj1napr3lcbr8bv2l6284p1-file-5.45/bin)
which: no doxygen in (/nix/store/a1bgawmhzc80g78941xr0f0ba37514l2-clang-wrapper-19.1.7/bin:/nix/store/25lj53ylibs00w72sa3bnapn6qv73vaq-clang-19.1.7/bin:/nix/store/4419xj3qgn8ir8qigdk5vmbf2gfkfa8x-coreutils-9.7/bin:/nix/store/kc9y5xflxl0ggmsxzsnhdgdpmffkgw6x-cctools-binutils-darwin-wrapper-1010.6/bin:/nix/store/i9mixba1994pvvac743p24rbvn7phhq8-cctools-binutils-darwin-1010.6/bin:/nix/store/axn4gy95fp9ihw21s7j7vs05ja6hcpml-xcbuild-0.1.1-unstable-2019-11-20-xcrun/bin:/nix/store/884gns60z8vjb4r67s0jqpfs2ms43ds9-which-2.23/bin:/nix/store/c35qnqp2w3nzcz14xhz9fvrs8xlghv97-libiconv-109/bin:/nix/store/4419xj3qgn8ir8qigdk5vmbf2gfkfa8x-coreutils-9.7/bin:/nix/store/dy362qhfnbwpmgl2640ais7c8l96m36j-findutils-4.10.0/bin:/nix/store/qljc0pg7a1892rkyr067jkgnwklq7msx-diffutils-3.12/bin:/nix/store/yps6adxhn723bfh2nzjiqj5v8kg6x56p-gnused-4.9/bin:/nix/store/js0k9pjw7hs7bcmpqk1z9ic7alng57pp-gnugrep-3.12/bin:/nix/store/jk41c12k87g2rjzvp8rd2wqyrjlpb9k8-gawk-5.3.2/bin:/nix/store/zpdnx6afg2l6ax80kh1zardbcvdmx66f-gnutar-1.35/bin:/nix/store/vz9r3lpbaxwap29kixvns0md9cqsccm2-gzip-1.14/bin:/nix/store/x7sym33nkfldh17vsxdrr1r2059p2xwv-bzip2-1.0.8-bin/bin:/nix/store/9skp0bwibcghf7ba5n5q6aqwgb161i9k-gnumake-4.4.1/bin:/nix/store/qcy443gcdq9a5x7lqi2js0bsdmaks77y-bash-5.3p3/bin:/nix/store/lia0hak1r4ksr6940d7ba4dbvhnhxhq2-patch-2.8/bin:/nix/store/0f7n9zh00yly71ri3aiy19pp1sh133ax-xz-5.8.1-bin/bin:/nix/store/y357ras1saj1napr3lcbr8bv2l6284p1-file-5.45/bin)
WARNING! Doxygen is not available. Will skip &#x27;dox&#x27; target
mkdir -p lib
clang -o lib/libsupernovas.so.1 -Iinclude -DDEFAULT_SOLSYS=3 -DBUILTIN_SOLSYS3=1 -DBUILTIN_SOLSYS_EPHEM_READER=1 -DDEFAULT_CIO_LOCATOR_FILE=\&quot;/usr/share/CIO_RA.TXT\&quot; -g -Os -Wall src/target.c src/observer.c src/earth.c src/equinox.c src/coords.c src/system.c src/cio.c src/orbital.c src/spectral.c src/grav.c src/nutation.c src/timescale.c src/frames.c src/place.c src/calendar.c src/refract.c src/naif.c src/parse.c src/plugin.c src/util.c src/planets.c src/solsys3.c src/solsys-ephem.c -shared -fPIC -Wl,-soname,libsupernovas.so.1 -lm
ld: unknown option: -soname
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [build.mk:15: lib/libsupernovas.so.1] Error 1</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- supernovas

---

Error logs: `aarch64-darwin`

supernovas
<pre>unpacking source archive /nix/store/5gcf7i0s7p2i9w52rjr9m7b2mghvc2rx-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/3g3sgwpnig8sd0w9wbs7d5gy512r43cq-bash-5.3p3/bin/bash
which: no ldconfig in (/nix/store/k4mvgh65zn6xb4f6zs9kypz4lq8sgmk3-clang-wrapper-19.1.7/bin:/nix/store/h7s2kf798azdmxpj7fccdirlb1hys3r8-clang-19.1.7/bin:/nix/store/9i147r2fj9gj295jxa0nf2m4nwdkc94r-coreutils-9.7/bin:/nix/store/8fgyb2w8zqwg1xmhbi766vvdghihx0m6-cctools-binutils-darwin-wrapper-1010.6/bin:/nix/store/l1z4c8rbk8fijd7f9xn1mr1a4ax6qwc1-cctools-binutils-darwin-1010.6/bin:/nix/store/2hf4za3kcpm5gfsbff9w2yfj9ksf2xa5-xcbuild-0.1.1-unstable-2019-11-20-xcrun/bin:/nix/store/ib5b16x3rb6lhwbhj3jy604hyfv8f1pf-which-2.23/bin:/nix/store/pff8c9a4l487r0jaipibq21mkww5f1yw-libiconv-109/bin:/nix/store/9i147r2fj9gj295jxa0nf2m4nwdkc94r-coreutils-9.7/bin:/nix/store/c09zwg0n8sgii76cy1ggmfs950srn4fv-findutils-4.10.0/bin:/nix/store/6p1kfmr4lsn6w42rnq2svg0gmwshr94s-diffutils-3.12/bin:/nix/store/vl63mv5qaqyfgb3y76p8zijacjm2rif3-gnused-4.9/bin:/nix/store/rvhvjvwcssnz7i8yyp436h7qrql2pvcz-gnugrep-3.12/bin:/nix/store/ahsg0s563409iwkin6pyyxxfwhrscrqs-gawk-5.3.2/bin:/nix/store/7gb37jk1hjsb8kww238by7cw1qi9sczm-gnutar-1.35/bin:/nix/store/j4mskihmv8k0fapkgjhgzci617n4qbpp-gzip-1.14/bin:/nix/store/i61lqrcdlx80p9hbgh1a9cmv8ibcn9ib-bzip2-1.0.8-bin/bin:/nix/store/hyrkz96cpqn5f0f5p7ng3fq0f044h0hb-gnumake-4.4.1/bin:/nix/store/3g3sgwpnig8sd0w9wbs7d5gy512r43cq-bash-5.3p3/bin:/nix/store/0bnp7z85h3m6559bvpfx874zjan7impi-patch-2.8/bin:/nix/store/brga3r03n3facxrgyajawm2jkmmyh5pd-xz-5.8.1-bin/bin:/nix/store/43zqrnqn3y4j6zw8m85b8zld9acg8i3v-file-5.45/bin)
which: no doxygen in (/nix/store/k4mvgh65zn6xb4f6zs9kypz4lq8sgmk3-clang-wrapper-19.1.7/bin:/nix/store/h7s2kf798azdmxpj7fccdirlb1hys3r8-clang-19.1.7/bin:/nix/store/9i147r2fj9gj295jxa0nf2m4nwdkc94r-coreutils-9.7/bin:/nix/store/8fgyb2w8zqwg1xmhbi766vvdghihx0m6-cctools-binutils-darwin-wrapper-1010.6/bin:/nix/store/l1z4c8rbk8fijd7f9xn1mr1a4ax6qwc1-cctools-binutils-darwin-1010.6/bin:/nix/store/2hf4za3kcpm5gfsbff9w2yfj9ksf2xa5-xcbuild-0.1.1-unstable-2019-11-20-xcrun/bin:/nix/store/ib5b16x3rb6lhwbhj3jy604hyfv8f1pf-which-2.23/bin:/nix/store/pff8c9a4l487r0jaipibq21mkww5f1yw-libiconv-109/bin:/nix/store/9i147r2fj9gj295jxa0nf2m4nwdkc94r-coreutils-9.7/bin:/nix/store/c09zwg0n8sgii76cy1ggmfs950srn4fv-findutils-4.10.0/bin:/nix/store/6p1kfmr4lsn6w42rnq2svg0gmwshr94s-diffutils-3.12/bin:/nix/store/vl63mv5qaqyfgb3y76p8zijacjm2rif3-gnused-4.9/bin:/nix/store/rvhvjvwcssnz7i8yyp436h7qrql2pvcz-gnugrep-3.12/bin:/nix/store/ahsg0s563409iwkin6pyyxxfwhrscrqs-gawk-5.3.2/bin:/nix/store/7gb37jk1hjsb8kww238by7cw1qi9sczm-gnutar-1.35/bin:/nix/store/j4mskihmv8k0fapkgjhgzci617n4qbpp-gzip-1.14/bin:/nix/store/i61lqrcdlx80p9hbgh1a9cmv8ibcn9ib-bzip2-1.0.8-bin/bin:/nix/store/hyrkz96cpqn5f0f5p7ng3fq0f044h0hb-gnumake-4.4.1/bin:/nix/store/3g3sgwpnig8sd0w9wbs7d5gy512r43cq-bash-5.3p3/bin:/nix/store/0bnp7z85h3m6559bvpfx874zjan7impi-patch-2.8/bin:/nix/store/brga3r03n3facxrgyajawm2jkmmyh5pd-xz-5.8.1-bin/bin:/nix/store/43zqrnqn3y4j6zw8m85b8zld9acg8i3v-file-5.45/bin)
WARNING! Doxygen is not available. Will skip &#x27;dox&#x27; target
mkdir -p lib
clang -o lib/libsupernovas.so.1 -Iinclude -DDEFAULT_SOLSYS=3 -DBUILTIN_SOLSYS3=1 -DBUILTIN_SOLSYS_EPHEM_READER=1 -DDEFAULT_CIO_LOCATOR_FILE=\&quot;/usr/share/CIO_RA.TXT\&quot; -g -Os -Wall src/target.c src/observer.c src/earth.c src/equinox.c src/coords.c src/system.c src/cio.c src/orbital.c src/spectral.c src/grav.c src/nutation.c src/timescale.c src/frames.c src/place.c src/calendar.c src/refract.c src/naif.c src/parse.c src/plugin.c src/util.c src/planets.c src/solsys3.c src/solsys-ephem.c -shared -fPIC -Wl,-soname,libsupernovas.so.1 -lm
ld: unknown option: -soname
clang: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [build.mk:15: lib/libsupernovas.so.1] Error 1</pre>
