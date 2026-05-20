From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] casacore,casacpp: fix build on darwin
Date: Wed, 20 May 2026 01:58:23 +0000
Message-ID: <522111.c4493834730@nixpkgs.nixlore.dev>
In-Reply-To: <522111@nixpkgs.nixlore.dev>
References: <522111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522111#issuecomment-4493834730
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 522111`
Commit: [`ec39d13c2ba9035c30f3b1d240e6ab293ee54295`](https://github.com/NixOS/nixpkgs/commit/ec39d13c2ba9035c30f3b1d240e6ab293ee54295) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ec39d13c2ba9035c30f3b1d240e6ab293ee54295..pull/522111/head))
Merge: [`404dbf727f3d6a7da7652472a2fe8fee1ace4e8e`](https://github.com/NixOS/nixpkgs/commit/404dbf727f3d6a7da7652472a2fe8fee1ace4e8e)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/26135153360

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- casacpp
- python313Packages.casatasks
- python313Packages.casatools
- python314Packages.casatasks
- python314Packages.casatools

  :white_check_mark: 1 package built:

- casacore

---

casacpp
<pre>[ 46%] Building CXX object alma/CMakeFiles/casacpp_alma.dir/Enumtcl/SyscalMethod.cc.o
[ 47%] Building CXX object alma/CMakeFiles/casacpp_alma.dir/Enumtcl/TimeSampling.cc.o
[ 47%] Building CXX object alma/CMakeFiles/casacpp_alma.dir/Enumtcl/TimeScale.cc.o
[ 47%] Building CXX object alma/CMakeFiles/casacpp_alma.dir/Enumtcl/WVRMethod.cc.o
[ 47%] Building CXX object alma/CMakeFiles/casacpp_alma.dir/Enumtcl/WeightType.cc.o
[ 47%] Building CXX object alma/CMakeFiles/casacpp_alma.dir/Enumtcl/WindowFunction.cc.o
[ 47%] Building CXX object alma/CMakeFiles/casacpp_alma.dir/MS2ASDM/MS2ASDM.cc.o
/nix/build/nix-6976-3671564129/casa6/casatools/src/code/alma/MS2ASDM/MS2ASDM.cc:146:8: warning: &#x27;sprintf&#x27; is deprecated: This function is provided for compatibility reasons only.  Due to security concerns inherent in the design of sprintf(3), it is highly recommended that you use snprintf(3) instead. [-Wdeprecated-declarations]
  146 |     if(sprintf(cstr,&quot;%x&quot;, runningId_p) &gt; 0){
      |        ^
/nix/store/mwxca44jqzkpw41r2kbl0j52v6llsp6i-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/stdio.h:180:1: note: &#x27;sprintf&#x27; has been explicitly marked deprecated here
  180 | __deprecated_msg(&quot;This function is provided for compatibility reasons only.  Due to security concerns inherent in the design of sprintf(3), it is highly recommended that you use snprintf(3) instead.&quot;)
      | ^
/nix/store/mwxca44jqzkpw41r2kbl0j52v6llsp6i-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/sys/cdefs.h:218:48: note: expanded from macro &#x27;__deprecated_msg&#x27;
  218 |         #define __deprecated_msg(_msg) __attribute__((__deprecated__(_msg)))
      |                                                       ^
1 warning generated.
[ 47%] Linking CXX shared library libcasacpp_alma.dylib
[ 47%] Built target casacpp_alma
make: *** [Makefile:136: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 5 packages failed to build:

- casacpp
- python313Packages.casatasks
- python313Packages.casatools
- python314Packages.casatasks
- python314Packages.casatools

  :white_check_mark: 1 package built:

- casacore

---

casacpp
<pre>[ 49%] Building CXX object components/CMakeFiles/casacpp_components.dir/ComponentModels/TabularSpectrum.cc.o
[ 49%] Building CXX object components/CMakeFiles/casacpp_components.dir/ComponentModels/TwoSidedShape.cc.o
[ 49%] Building CXX object components/CMakeFiles/casacpp_components.dir/SpectralComponents/CompiledSpectralElement.cc.o
[ 49%] Building CXX object components/CMakeFiles/casacpp_components.dir/SpectralComponents/GaussianMultipletSpectralElement.cc.o
[ 49%] Building CXX object components/CMakeFiles/casacpp_components.dir/SpectralComponents/GaussianSpectralElement.cc.o
[ 49%] Building CXX object components/CMakeFiles/casacpp_components.dir/SpectralComponents/LogTransformedPolynomialSpectralElement.cc.o
[ 49%] Building CXX object components/CMakeFiles/casacpp_components.dir/SpectralComponents/LorentzianSpectralElement.cc.o
[ 49%] Building CXX object components/CMakeFiles/casacpp_components.dir/SpectralComponents/PCFSpectralElement.cc.o
[ 49%] Building CXX object components/CMakeFiles/casacpp_components.dir/SpectralComponents/PolynomialSpectralElement.cc.o
[ 49%] Building CXX object components/CMakeFiles/casacpp_components.dir/SpectralComponents/PowerLogPolynomialSpectralElement.cc.o
[ 50%] Building CXX object components/CMakeFiles/casacpp_components.dir/SpectralComponents/SpectralElement.cc.o
[ 50%] Building CXX object components/CMakeFiles/casacpp_components.dir/SpectralComponents/SpectralElement2.cc.o
[ 50%] Building CXX object components/CMakeFiles/casacpp_components.dir/SpectralComponents/SpectralElementFactory.cc.o
[ 50%] Building CXX object components/CMakeFiles/casacpp_components.dir/SpectralComponents/SpectralEstimate.cc.o
[ 50%] Building CXX object components/CMakeFiles/casacpp_components.dir/SpectralComponents/SpectralFit.cc.o
[ 50%] Building CXX object components/CMakeFiles/casacpp_components.dir/SpectralComponents/SpectralList.cc.o
[ 50%] Building CXX object components/CMakeFiles/casacpp_components.dir/SpectralComponents/SpectralListFactory.cc.o
[ 50%] Linking CXX shared library libcasacpp_components.dylib
[ 50%] Built target casacpp_components
make: *** [Makefile:136: all] Error 2</pre>
