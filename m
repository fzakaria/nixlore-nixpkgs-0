From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] R updates
Date: Sun, 12 Jul 2026 01:45:09 +0000
Message-ID: <539315.c4949514882@nixpkgs.nixlore.dev>
In-Reply-To: <539315@nixpkgs.nixlore.dev>
References: <539315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539315#issuecomment-4949514882
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 539315`
Commit: `7b2055a5b0360b75255b3224eb0547629f1f7bfb`

---
### `aarch64-darwin`

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 40 packages failed to build:

- R
- ark
- breseq
- diffoscope
- git-unroll
- jupyter-all
- macaulay2
- ocamlPackages.ocaml-r
- ocamlPackages_latest.ocaml-r
- postgresql14Packages.plr
- postgresql15Packages.plr
- postgresql16Packages.plr
- postgresql17Packages.plr
- postgresqlPackages.plr (postgresql18Packages.plr)
- postgresql19Packages.plr
- python313Packages.cnvkit
- python313Packages.otter-grader
- python313Packages.rchitect
- python313Packages.rpy2
- python313Packages.rpy2-rinterface
- python313Packages.rpy2-robjects
- python314Packages.cnvkit
- python314Packages.otter-grader
- python314Packages.rchitect
- python314Packages.rpy2
- python314Packages.rpy2-rinterface
- python314Packages.rpy2-robjects
- quarto
- radian
- resorter
- rstudio
- rstudioWrapper
- sage
- sageWithDoc
- spark (spark4, spark_4_0)
- spark3 (spark_3_5)
- spark_3_4
- spip
- tests.pkg-config.defaultPkgConfigPackages.libR
- vscode-extensions.reditorsupport.r

---

R
<pre>  906 |         [ci-&gt;view unlockFocus];
      |                   ^
/nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSView.h:188:1: note: &#x27;unlockFocus&#x27; has been explicitly marked deprecated here
  188 | - (void)unlockFocus API_DEPRECATED(&quot;To draw, subclass NSView and implement -drawRect:; AppKit&#x27;s automatic deferred display mechanism will call -drawRect: as necessary to display the view.&quot;, macos(10.0,10.14));
      | ^
29 warnings generated.
/nix/store/yn81qpksaxk576qb807fsck5ch7zmj6c-clang-wrapper-21.1.8/bin/cc -std=gnu23 -dynamiclib -Wl,-headerpad_max_install_names -undefined dynamic_lookup -L../../../../lib -L/nix/store/aw4j0rmdz7vh3rrqjyrxmlfcqyyzhxm9-libcxx-21.1.6+apple-sdk-26.5/lib -o grDevices.so axis_scales.o chull.o devices.o init.o stubs.o colors.o clippath.o patterns.o mask.o group.o devCairo.o devPicTeX.o devPS.o devQuartz.o qdBitmap.o qdPDF.o qdCocoa.o -framework AppKit -lz -L../../../../lib -lR
/nix/store/pnd38c1w69ajjfmpsajbz7i72jd2i62v-cctools-binutils-darwin-wrapper-1010.6/bin/ld: line 292:  9371 Trace/BPT trap: 5          /nix/store/zhb8xrwn0mp0xk3argfbh8w73c4cipqs-cctools-binutils-darwin-1010.6/bin/ld &quot;@$responseFile&quot;
clang: error: linker command failed with exit code 133 (use -v to see invocation)
make[5]: *** [../../../../share/make/shlib.mk:10: grDevices.so] Error 1
make[5]: Leaving directory &#x27;/nix/var/nix/builds/nix-63398-3566769738/R-4.6.1/src/library/grDevices/src&#x27;
make[4]: *** [../../../share/make/basepkg.mk:140: mksrc] Error 1
make[4]: Leaving directory &#x27;/nix/var/nix/builds/nix-63398-3566769738/R-4.6.1/src/library/grDevices&#x27;
make[3]: *** [Makefile:27: all] Error 2
make[3]: Leaving directory &#x27;/nix/var/nix/builds/nix-63398-3566769738/R-4.6.1/src/library/grDevices&#x27;
make[2]: *** [Makefile:39: R] Error 1
make[2]: Leaving directory &#x27;/nix/var/nix/builds/nix-63398-3566769738/R-4.6.1/src/library&#x27;
make[1]: *** [Makefile:28: R] Error 1
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-63398-3566769738/R-4.6.1/src&#x27;
make: *** [Makefile:61: R] Error 1</pre>
