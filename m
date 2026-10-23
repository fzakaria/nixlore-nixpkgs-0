From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidiaPackages.production: 595.104.02 -> 595.112.07
Date: Fri, 23 Oct 2026 13:16:30 +0000
Message-ID: <577841.c6365767911@nixpkgs.nixlore.dev>
In-Reply-To: <577841@nixpkgs.nixlore.dev>
References: <577841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577841#issuecomment-6365767911
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 577841 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }' --checkout commit`
Commit: `2c2b6d237044df5fc690601ea03b1afbdc0e19c6`

---
### `x86_64-linux`

  :fast_forward: 13 packages marked as broken and skipped:

- bumblebee
- haskellPackages.Obsidian
- haskellPackages.accelerate-bignum
- haskellPackages.accelerate-blas
- haskellPackages.accelerate-cublas
- haskellPackages.accelerate-cuda
- haskellPackages.accelerate-cufft
- haskellPackages.accelerate-examples
- haskellPackages.accelerate-fft
- haskellPackages.accelerate-fourier-benchmark
- haskellPackages.accelerate-kullback-liebler
- haskellPackages.wigner-ville-accelerate
- primus

  :x: 9 packages failed to build:

- goverlay
- haskellPackages.accelerate-llvm-ptx
- haskellPackages.cublas
- haskellPackages.cufft
- haskellPackages.cusolver
- haskellPackages.cusparse
- haskellPackages.libnvvm
- haskellPackages.nvvm
- xpraWithNvenc

  :white_check_mark: 28 packages built:

- bottles
- bottles-unwrapped
- gl-gsync-demo
- gwe
- haskellPackages.cuda
- libvibrant
- linuxKernel.packages.linux_6_1.nvidia_x11 (linuxKernel.packages.linux_6_12.nvidia_x11, linuxKernel.packages.linux_6_18.nvidia_x11, linuxKernel.packages.linux_6_6.nvidia_x11, linuxKernel.packages.linux_7_2.nvidia_x11, linuxKernel.packages.linux_7_3.nvidia_x11, linuxKernel.packages.linux_xanmod.nvidia_x11, linuxKernel.packages.linux_xanmod_latest.nvidia_x11, linuxKernel.packages.linux_xanmod_stable.nvidia_x11, linuxKernel.packages.linux_zen.nvidia_x11)
- linuxKernel.packages.linux_6_1.nvidia_x11_production_open
- linuxKernel.packages.linux_6_12.nvidia_x11_production_open
- linuxKernel.packages.linux_6_18.nvidia_x11_production_open
- linuxKernel.packages.linux_6_6.nvidia_x11_production_open
- linuxKernel.packages.linux_7_2.nvidia_x11_production_open
- linuxKernel.packages.linux_7_3.nvidia_x11_production_open
- linuxKernel.packages.linux_xanmod.nvidia_x11_production_open
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_production_open (linuxKernel.packages.linux_xanmod_stable.nvidia_x11_production_open)
- linuxKernel.packages.linux_zen.nvidia_x11_production_open
- mangohud
- mangojuice
- nero-umu
- nvfancontrol
- pantheon.elementary-greeter
- pantheon.elementary-monitor
- pantheon.wingpanel-with-indicators
- tuxclocker
- tuxclocker-nvidia-plugin
- tuxclocker-plugins-with-unfree
- vibrantlinux
- xfce4-sensors-plugin

---

Error logs: `x86_64-linux`

goverlay
<pre>Hint: (lazarus) normal output directory of package LazOpenGLContext 0.0.1 is not writable: &quot;/nix/store/v7mrppkyfdvr1igkamw8d9ldnj1ns2c1-lazarus-qt6-4.8-0/share/lazarus/components/opengl/lib/x86_64-linux/qt6/&quot;
Hint: (lazarus) Fallback output directory of LazOpenGLContext: /build/.home/.lazarus/lib/LazOpenGLContext/lib/x86_64-linux/qt6
Hint: (lazarus) Missing state file of LazOpenGLContext 0.0.1: /build/.home/.lazarus/lib/LazOpenGLContext/lib/x86_64-linux/qt6/lazopenglcontext.compiled
[FORMS.PP] ExceptionOccurred
  Sender=EThread
  Exception=Failed to create new thread
  Stack trace:
  $0000000000445286
  $00000000004456A1
  $000000000097AF64  WORK,  line 1378 of exttools.pas
  $00000000009790C8  EXECUTE,  line 947 of exttools.pas
  $0000000000513D5A  EXECUTE,  line 946 of ideexterntoolintf.pas
  $000000000058C082  COMPILEREQUIREDPACKAGES,  line 4294 of packagesystem.pas
  $0000000000405DF7  STARTBUILDING,  line 893 of lazbuild.lpr
  $0000000000405675  BUILDPROJECT,  line 1046 of lazbuild.lpr
  $00000000004039DA  BUILDFILE,  line 487 of lazbuild.lpr
  $00000000004092ED  RUN,  line 1525 of lazbuild.lpr
  $000000000040C1ED  main,  line 1934 of lazbuild.lpr
Exception at 0000000000445286: EThread:
Failed to create new thread.</pre>

haskellPackages.accelerate-llvm-ptx
<pre>[1 of 2] Compiling Data.Array.Accelerate.LLVM.PTX.NoFib.RunQ ( test/nofib/Data/Array/Accelerate/LLVM/PTX/NoFib/RunQ.hs, dist/build/nofib-llvm-ptx/nofib-llvm-ptx-tmp/Data/Array/Accelerate/LLVM/PTX/NoFib/RunQ.o )
test/nofib/Data/Array/Accelerate/LLVM/PTX/NoFib/RunQ.hs:29:15: error: [8;;https://errors.haskell.org/messages/GHC-87897GHC-878978;;]
    • Exception when trying to run compile-time code:

*** Internal error in package accelerate ***
*** Please submit a bug report at https://github.com/AccelerateHS/accelerate/issues

CUDA Exception: no CUDA-capable device is detected
CallStack (from HasCallStack):
  internalError: Data.Array.Accelerate.LLVM.PTX.State:55:9

      Code: (GPU.runQ
               $ \ a -&gt; A.sum (A.map (+ 1) (a :: GPU.Acc (A.Vector Int))))
    • In the untyped splice:
        $(GPU.runQ
            $ \ a -&gt; A.sum (A.map (+ 1) (a :: A.Acc (A.Vector Int))))
   |
29 |       !prog = $(GPU.runQ $ \a -&gt; A.sum (A.map (+1) (a :: A.Acc (A.Vector Int))))
   |               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
</pre>

haskellPackages.cublas
<pre>      Perhaps use one of these:
        ‘getHookedBuildInfo’ (line 184),
        ‘showHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint),
        ‘writeHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint)
    |
189 |       readHookedBuildInfo verbosity customBuildInfoFilePath
    |       ^^^^^^^^^^^^^^^^^^^

Setup.hs:196:11: error: [8;;https://errors.haskell.org/messages/GHC-88464GHC-884648;;]
    Variable not in scope:
      readHookedBuildInfo :: Verbosity -&gt; FilePath -&gt; IO HookedBuildInfo
    Suggested fix:
      Perhaps use one of these:
        ‘getHookedBuildInfo’ (line 184),
        ‘showHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint),
        ‘writeHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint)
    |
196 |           readHookedBuildInfo verbosity generatedBuildInfoFilePath
    |           ^^^^^^^^^^^^^^^^^^^
</pre>

haskellPackages.cufft
<pre>      Perhaps use one of these:
        ‘getHookedBuildInfo’ (line 210),
        ‘showHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint),
        ‘writeHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint)
    |
215 |       readHookedBuildInfo verbosity customBuildInfoFilePath
    |       ^^^^^^^^^^^^^^^^^^^

Setup.hs:222:11: error: [8;;https://errors.haskell.org/messages/GHC-88464GHC-884648;;]
    Variable not in scope:
      readHookedBuildInfo :: Verbosity -&gt; FilePath -&gt; IO HookedBuildInfo
    Suggested fix:
      Perhaps use one of these:
        ‘getHookedBuildInfo’ (line 210),
        ‘showHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint),
        ‘writeHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint)
    |
222 |           readHookedBuildInfo verbosity generatedBuildInfoFilePath
    |           ^^^^^^^^^^^^^^^^^^^
</pre>

haskellPackages.cusparse
<pre>      Perhaps use one of these:
        ‘getHookedBuildInfo’ (line 180),
        ‘showHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint),
        ‘writeHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint)
    |
185 |       readHookedBuildInfo verbosity customBuildInfoFilePath
    |       ^^^^^^^^^^^^^^^^^^^

Setup.hs:192:11: error: [8;;https://errors.haskell.org/messages/GHC-88464GHC-884648;;]
    Variable not in scope:
      readHookedBuildInfo :: Verbosity -&gt; FilePath -&gt; IO HookedBuildInfo
    Suggested fix:
      Perhaps use one of these:
        ‘getHookedBuildInfo’ (line 180),
        ‘showHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint),
        ‘writeHookedBuildInfo’ (imported from Distribution.PackageDescription.PrettyPrint)
    |
192 |           readHookedBuildInfo verbosity generatedBuildInfoFilePath
    |           ^^^^^^^^^^^^^^^^^^^
</pre>

haskellPackages.libnvvm
<pre>/nix/store/747aj3l9dzkwncryxf6mpzdszh0h2gbc-ghc-9.10.3/bin/hsc2hs-ghc-9.10.3
Using hscolour version 1.25 found on system at:
/nix/store/fp2wsxdpbg13anc4jv0cfmmi7f3ahjy2-hscolour-1.25/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/r5ri78axx1qggkjq3vawywlzglg70b5w-gcc-wrapper-16.2.0/bin/ld
No pkg-config found
Using runghc version 9.10.3 found on system at:
/nix/store/747aj3l9dzkwncryxf6mpzdszh0h2gbc-ghc-9.10.3/bin/runghc-9.10.3
Using strip version 2.46 found on system at:
/nix/store/r5ri78axx1qggkjq3vawywlzglg70b5w-gcc-wrapper-16.2.0/bin/strip
Using tar found on system at:
/nix/store/n318yf1q5vysgh2qn6fd1q8yjy9vmwvh-gnutar-1.35/bin/tar
No uhc found
Error: [Cabal-4345]
Missing dependency on a foreign library:
* Missing (or bad) header file: nvvm.h
* Missing (or bad) C library: nvvm
If the header file does exist, it may contain errors that are caught by the C compiler at the preprocessing stage. In this case you can re-run configure with the verbosity flag -v3 to see the error messages.
</pre>

haskellPackages.nvvm
<pre>        Actual: String
    • In the expression: &quot;chs&quot;
      In the first argument of ‘(:)’, namely ‘(&quot;chs&quot;, pp_c2hs)’
      In the expression:
        (&quot;chs&quot;, pp_c2hs) : filter (\ x -&gt; fst x /= &quot;chs&quot;) preprocessors
    |
109 |         , hookedPreProcessors = (&quot;chs&quot;, pp_c2hs) : filter (\x -&gt; fst x /= &quot;chs&quot;) preprocessors
    |                                  ^^^^^

Setup.hs:109:75: error: [8;;https://errors.haskell.org/messages/GHC-83865GHC-838658;;]
    • Couldn&#x27;t match type ‘[Char]’ with ‘Suffix’
      Expected: Suffix
        Actual: String
    • In the second argument of ‘(/=)’, namely ‘&quot;chs&quot;’
      In the expression: fst x /= &quot;chs&quot;
      In the first argument of ‘filter’, namely ‘(\ x -&gt; fst x /= &quot;chs&quot;)’
    |
109 |         , hookedPreProcessors = (&quot;chs&quot;, pp_c2hs) : filter (\x -&gt; fst x /= &quot;chs&quot;) preprocessors
    |                                                                           ^^^^^
</pre>

xpraWithNvenc
<pre>warning: no files found matching &#x27;perf&#x27; under directory &#x27;tests&#x27;
warning: no files found matching &#x27;scripts&#x27; under directory &#x27;tests&#x27;
warning: no files found matching &#x27;unit&#x27; under directory &#x27;tests/unittests&#x27;
warning: no previously-included files matching &#x27;*~&#x27; found anywhere in distribution
warning: no previously-included files matching &#x27;#*&#x27; found anywhere in distribution
warning: no previously-included files matching &#x27;*.orig&#x27; found anywhere in distribution
warning: no previously-included files matching &#x27;*.bak&#x27; found anywhere in distribution
warning: no previously-included files matching &#x27;*.rej&#x27; found anywhere in distribution
warning: no previously-included files matching &#x27;*.pxi&#x27; found anywhere in distribution
no previously-included directories found matching &#x27;venv&#x27;
no previously-included directories found matching &#x27;cuda&#x27;
no previously-included directories found matching &#x27;dist&#x27;
no previously-included directories found matching &#x27;cache&#x27;
no previously-included directories found matching &#x27;opt&#x27;
/nix/store/y6ri2r743ckh5kk160r461czl9n2f2wf-binutils-2.46/bin/ld.bfd: cannot find -lcuda: No such file or directory
collect2: error: ld returned 1 exit status
error: command &#x27;/nix/store/r5ri78axx1qggkjq3vawywlzglg70b5w-gcc-wrapper-16.2.0/bin/gcc&#x27; failed with exit code 1

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
