From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.nvidiaPackages.production: 620.73.04 -> 620.85.02, install nvngx_update.exe for proton
Date: Fri, 04 Dec 2026 12:17:50 +0000
Message-ID: <596390.c7411239348@nixpkgs.nixlore.dev>
In-Reply-To: <596390@nixpkgs.nixlore.dev>
References: <596390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596390#issuecomment-7411239348
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 596390 --extra-nixpkgs-config '{ nvidia.acceptLicense = true; }' --checkout commit`
Commit: `53e34f9ad21bc1d2031c65cdd9b94e201e6a4c4b`

---
### `x86_64-linux`

  ⏩ 27 packages marked as broken and skipped:

- haskellPackages.Obsidian
- haskellPackages.accelerate-blas
- haskellPackages.accelerate-cublas
- haskellPackages.accelerate-bignum
- haskellPackages.accelerate-cufft
- haskellPackages.accelerate-examples
- haskellPackages.accelerate-fft
- haskellPackages.accelerate-cuda
- haskellPackages.accelerate-kullback-liebler
- haskellPackages.accelerate-fourier-benchmark
- haskellPackages.wigner-ville-accelerate
- linuxKernel.packages.linux_7_3.nvidia_x11_legacy340
- linuxKernel.packages.linux_7_3.nvidia_x11_legacy390
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy340
- linuxKernel.packages.linux_xanmod_latest.nvidia_x11_legacy390
- linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy340
- linuxKernel.packages.linux_xanmod_stable.nvidia_x11_legacy390
- linuxKernel.packages.linux_zen.nvidia_x11_legacy340
- linuxKernel.packages.linux_zen.nvidia_x11_legacy390
- linuxPackages_latest.nvidia_x11_legacy390
- linuxPackages_latest.nvidia_x11_legacy340
- linuxPackages_xanmod_latest.nvidia_x11_legacy340
- linuxPackages_xanmod_latest.nvidia_x11_legacy390
- linuxPackages_xanmod_stable.nvidia_x11_legacy340
- linuxPackages_xanmod_stable.nvidia_x11_legacy390
- linuxPackages_zen.nvidia_x11_legacy390
- linuxPackages_zen.nvidia_x11_legacy340

  ❌ 8 packages failed to build:

- haskellPackages.accelerate-llvm-ptx
- haskellPackages.cublas
- haskellPackages.cusolver
- haskellPackages.cusparse
- haskellPackages.libnvvm
- haskellPackages.cufft
- haskellPackages.nvvm
- goverlay

  ✅ 39 packages built:

- gl-gsync-demo
- gwe
- bumblebee
- haskellPackages.cuda
- linuxPackages.nvidia_dc (linuxKernel.packages.linux_6_1.nvidia_dc, linuxPackages_latest.nvidia_dc, linuxPackages_xanmod.nvidia_dc, linuxPackages_xanmod_latest.nvidia_dc, linuxPackages_xanmod_stable.nvidia_dc, linuxPackages_zen.nvidia_dc)
- libvibrant
- linuxPackages.nvidia_x11 (linuxKernel.packages.linux_6_1.nvidia_x11, linuxPackages.nvidia_x11_latest, linuxPackages.nvidia_x11_production, linuxPackages_latest.nvidia_x11, linuxPackages_latest.nvidia_x11_latest, linuxPackages_latest.nvidia_x11_production, linuxPackages_xanmod.nvidia_x11, linuxPackages_xanmod.nvidia_x11_latest, linuxPackages_xanmod.nvidia_x11_production, linuxPackages_xanmod_latest.nvidia_x11, linuxPackages_xanmod_latest.nvidia_x11_latest, linuxPackages_xanmod_latest.nvidia_x11_production, linuxPackages_xanmod_stable.nvidia_x11_latest, linuxPackages_xanmod_stable.nvidia_x11, linuxPackages_xanmod_stable.nvidia_x11_production, linuxPackages_zen.nvidia_x11_latest, linuxPackages_zen.nvidia_x11, linuxPackages_zen.nvidia_x11_production)
- linuxPackages.nvidia_x11_beta (linuxKernel.packages.linux_6_1.nvidia_x11_beta, linuxPackages_latest.nvidia_x11_beta, linuxPackages_xanmod.nvidia_x11_beta, linuxPackages_xanmod_latest.nvidia_x11_beta, linuxPackages_xanmod_stable.nvidia_x11_beta, linuxPackages_zen.nvidia_x11_beta)
- linuxPackages.nvidia_x11_legacy340 (linuxKernel.packages.linux_6_1.nvidia_x11_legacy340, linuxPackages_xanmod.nvidia_x11_legacy340)
- linuxPackages.nvidia_x11_legacy390 (linuxKernel.packages.linux_6_1.nvidia_x11_legacy390, linuxPackages_xanmod.nvidia_x11_legacy390)
- linuxPackages.nvidia_x11_legacy470 (linuxKernel.packages.linux_6_1.nvidia_x11_legacy470, linuxPackages_latest.nvidia_x11_legacy470, linuxPackages_xanmod.nvidia_x11_legacy470, linuxPackages_xanmod_latest.nvidia_x11_legacy470, linuxPackages_xanmod_stable.nvidia_x11_legacy470, linuxPackages_zen.nvidia_x11_legacy470)
- linuxPackages.nvidia_x11_legacy535 (linuxKernel.packages.linux_6_1.nvidia_x11_legacy535, linuxPackages_latest.nvidia_x11_legacy535, linuxPackages_xanmod.nvidia_x11_legacy535, linuxPackages_xanmod_latest.nvidia_x11_legacy535, linuxPackages_xanmod_stable.nvidia_x11_legacy535, linuxPackages_zen.nvidia_x11_legacy535)
- linuxPackages.nvidia_x11_legacy580 (linuxKernel.packages.linux_6_1.nvidia_x11_legacy580, linuxPackages_latest.nvidia_x11_legacy580, linuxPackages_xanmod.nvidia_x11_legacy580, linuxPackages_xanmod_latest.nvidia_x11_legacy580, linuxPackages_xanmod_stable.nvidia_x11_legacy580, linuxPackages_zen.nvidia_x11_legacy580)
- linuxKernel.packages.linux_6_1.nvidia_x11_latest_open (linuxKernel.packages.linux_6_1.nvidia_x11_production_open, linuxKernel.packages.linux_6_1.nvidia_x11_stable_open)
- linuxPackages.nvidia_x11_vulkan_beta (linuxKernel.packages.linux_6_1.nvidia_x11_vulkan_beta, linuxPackages_latest.nvidia_x11_vulkan_beta, linuxPackages_xanmod.nvidia_x11_vulkan_beta, linuxPackages_xanmod_latest.nvidia_x11_vulkan_beta, linuxPackages_xanmod_stable.nvidia_x11_vulkan_beta, linuxPackages_zen.nvidia_x11_vulkan_beta)
- linuxKernel.packages.linux_6_12.nvidia_x11_latest_open (linuxKernel.packages.linux_6_12.nvidia_x11_production_open, linuxKernel.packages.linux_6_12.nvidia_x11_stable_open)
- linuxPackages.nvidia_x11_latest_open (linuxKernel.packages.linux_6_18.nvidia_x11_latest_open, linuxPackages.nvidia_x11_production_open, linuxPackages.nvidia_x11_stable_open)
- linuxKernel.packages.linux_6_6.nvidia_x11_latest_open (linuxKernel.packages.linux_6_6.nvidia_x11_production_open, linuxKernel.packages.linux_6_6.nvidia_x11_stable_open)
- linuxPackages_latest.nvidia_x11_latest_open (linuxKernel.packages.linux_7_3.nvidia_x11_latest_open, linuxPackages_latest.nvidia_x11_production_open, linuxPackages_latest.nvidia_x11_stable_open)
- linuxPackages_xanmod.nvidia_x11_latest_open (linuxKernel.packages.linux_xanmod.nvidia_x11_stable_open, linuxPackages_xanmod.nvidia_x11_production_open, linuxPackages_xanmod.nvidia_x11_stable_open)
- linuxPackages_xanmod_latest.nvidia_x11_latest_open (linuxKernel.packages.linux_xanmod_latest.nvidia_x11_latest_open, linuxPackages_xanmod_latest.nvidia_x11_stable_open, linuxPackages_xanmod_latest.nvidia_x11_production_open, linuxPackages_xanmod_stable.nvidia_x11_latest_open, linuxPackages_xanmod_stable.nvidia_x11_production_open, linuxPackages_xanmod_stable.nvidia_x11_stable_open)
- linuxPackages_zen.nvidia_x11_latest_open (linuxKernel.packages.linux_zen.nvidia_x11_stable_open, linuxPackages_zen.nvidia_x11_production_open, linuxPackages_zen.nvidia_x11_stable_open)
- bottles-unwrapped
- nvfancontrol
- mangohud
- nero-umu
- mangojuice
- primus
- tuxclocker
- tuxclocker-nvidia-plugin
- tuxclocker-plugins-with-unfree
- vibrantlinux
- xfce4-sensors-plugin
- pantheon.elementary-monitor
- epic-games-launcher
- xpraWithNvenc
- pantheon.wingpanel-with-indicators
- pantheon.elementary-greeter
- bottles

---

Error logs: `x86_64-linux`

haskellPackages.accelerate-llvm-ptx
<pre>
src/Data/Array/Accelerate/LLVM/PTX/Foreign.hs:87:1: warning: [8;;https://errors.haskell.org/messages/GHC-90584GHC-905848;;] [-Wderiving-typeable]
    • Deriving ‘Typeable’ has no effect: all types now auto-derive Typeable
    • In the stand-alone deriving instance for ‘Typeable ForeignExp’
   |
87 | deriving instance Typeable ForeignExp
   | ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

[37 of 44] Compiling Paths_accelerate_llvm_ptx ( dist/build/autogen/Paths_accelerate_llvm_ptx.hs, dist/build/Paths_accelerate_llvm_ptx.p_o )
[38 of 44] Compiling Data.Array.Accelerate.LLVM.PTX.Compile.Cache ( src/Data/Array/Accelerate/LLVM/PTX/Compile/Cache.hs, dist/build/Data/Array/Accelerate/LLVM/PTX/Compile/Cache.p_o )
[39 of 44] Compiling Data.Array.Accelerate.LLVM.PTX.Compile ( src/Data/Array/Accelerate/LLVM/PTX/Compile.hs, dist/build/Data/Array/Accelerate/LLVM/PTX/Compile.p_o )
[40 of 44] Compiling Data.Array.Accelerate.LLVM.PTX.Link ( src/Data/Array/Accelerate/LLVM/PTX/Link.hs, dist/build/Data/Array/Accelerate/LLVM/PTX/Link.p_o )
[41 of 44] Compiling Data.Array.Accelerate.LLVM.PTX.Execute ( src/Data/Array/Accelerate/LLVM/PTX/Execute.hs, dist/build/Data/Array/Accelerate/LLVM/PTX/Execute.p_o )
[42 of 44] Compiling Data.Array.Accelerate.LLVM.PTX.Embed ( src/Data/Array/Accelerate/LLVM/PTX/Embed.hs, dist/build/Data/Array/Accelerate/LLVM/PTX/Embed.p_o )
[43 of 44] Compiling Data.Array.Accelerate.LLVM.PTX ( src/Data/Array/Accelerate/LLVM/PTX.hs, dist/build/Data/Array/Accelerate/LLVM/PTX.p_o )
[44 of 44] Compiling System.Process.Extra ( src/System/Process/Extra.hs, dist/build/System/Process/Extra.p_o )
Preprocessing test suite &#x27;nofib-llvm-ptx&#x27; for accelerate-llvm-ptx-1.4.0.0...
Building test suite &#x27;nofib-llvm-ptx&#x27; for accelerate-llvm-ptx-1.4.0.0...
[1 of 2] Compiling Data.Array.Accelerate.LLVM.PTX.NoFib.RunQ ( test/nofib/Data/Array/Accelerate/LLVM/PTX/NoFib/RunQ.hs, dist/build/nofib-llvm-ptx/nofib-llvm-ptx-tmp/Data/Array/Accelerate/LLVM/PTX/NoFib/RunQ.o )
/nix/store/b3yx80389pp7i2f7qpl0yiqgxhj8saj3-stdenv-linux/setup: line 1771:   258 Segmentation fault         (core dumped) ./Setup build $buildFlags</pre>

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
<pre>/nix/store/7337d9saaqw6qpwcqb4042mmdz8ic38n-ghc-9.12.4.20261102/bin/hsc2hs-ghc-9.12.4.20261102
Using hscolour version 1.25 found on system at:
/nix/store/plwwfbld4lcm5f62dx40b6ddhb9v38yc-hscolour-1.25/bin/HsColour
No jhc found
Using ld found on system at:
/nix/store/ifybrwbk9v444cbc1nw2w40l7dfkxpjd-gcc-wrapper-16.2.0/bin/ld
No pkg-config found
Using runghc version 9.12.4.20261102 found on system at:
/nix/store/7337d9saaqw6qpwcqb4042mmdz8ic38n-ghc-9.12.4.20261102/bin/runghc-9.12.4.20261102
Using strip version 2.46 found on system at:
/nix/store/ifybrwbk9v444cbc1nw2w40l7dfkxpjd-gcc-wrapper-16.2.0/bin/strip
Using tar found on system at:
/nix/store/6xafji89ryqvxiv7p1ld5a5c0hqyyhcn-gnutar-1.35/bin/tar
No uhc found
Error: [Cabal-4345]
Missing dependency on a foreign library:
* Missing (or bad) header file: nvvm.h
* Missing (or bad) C library: nvvm
If the header file does exist, it may contain errors that are caught by the C compiler at the preprocessing stage. In this case you can re-run &#x27;Setup configure&#x27; with the verbosity flag -v3 to see the error messages.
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

haskellPackages.nvvm
<pre>    |                        ^^^^^^^^^^^^^

Setup.hs:442:16: error: [8;;https://errors.haskell.org/messages/GHC-83865GHC-838658;;]
    • Couldn&#x27;t match type: Distribution.Utils.Path.SymbolicPathX
                             Distribution.Utils.Path.AllowAbsolute
                             Distribution.Utils.Path.Pkg
                             (Distribution.Utils.Path.Dir Distribution.Utils.Path.Include)
                     with: [Char]
      Expected: [Char]
        Actual: Distribution.Utils.Path.SymbolicPath
                  Distribution.Utils.Path.Pkg
                  (Distribution.Utils.Path.Dir Distribution.Utils.Path.Include)
    • In the second argument of ‘(++)’, namely ‘dir’
      In the expression: &quot;-I&quot; ++ dir
      In the first argument of ‘(++)’, namely
        ‘[&quot;-I&quot; ++ dir | dir &lt;- includeDirs bi]’
    |
442 |    ++ [&quot;-I&quot; ++ dir | dir &lt;- includeDirs bi]
    |                ^^^
</pre>

goverlay
<pre>Hint: (lazarus) normal output directory of package LazOpenGLContext 0.0.1 is not writable: &quot;/nix/store/4ymyp0n4xmkffp1q43zh8lmmz8dmij0m-lazarus-qt6-4.8-0/share/lazarus/components/opengl/lib/x86_64-linux/qt6/&quot;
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
