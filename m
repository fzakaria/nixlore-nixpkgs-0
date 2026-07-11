From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: caffeine
Date: Sat, 11 Jul 2026 07:45:03 +0000
Message-ID: <540657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/540657
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

-

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/336878296

### Relevant log output

```console
CompileC /nix/var/nix/builds/nix-38936-1638341974/source/Intermediates/Caffeine.build/Release/Caffeine.build/Objects-normal/arm64/main.o main.m normal arm64 objective-c com.apple.compilers.llvm.clang.1_0.compiler
    cd /nix/var/nix/builds/nix-38936-1638341974/source
    export DEVELOPER_DIR=/nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4
    export PATH=/nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/usr/bin:/nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4/Platforms/MacOSX.platform/usr/local/bin:/nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4/Platforms/MacOSX.platform/usr/bin:/nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4/Platforms/MacOSX.platform/usr/local/bin:/nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4/Toolchains/XcodeDefault.xctoolchain/usr/bin:/nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4/Toolchains/XcodeDefault.xctoolchain/usr/libexec:/nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4/usr/bin:/nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4/usr/local/bin:/nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4/Tools:/nix/store/m1lf08cbjkwlra3bmz5rikkxs0520mgx-xcbuild-0.1.1-unstable-2019-11-20/bin:/nix/store/2wks0pigy47kr2hldrrmsin2fv8famn2-xcbuild-0.1.1-unstable-2019-11-20-xcrun/bin:/nix/store/yn81qpksaxk576qb807fsck5ch7zmj6c-clang-wrapper-21.1.8/bin:/nix/store/by209pw85kb3x9wq1dd70fbizx2rzw2x-clang-21.1.8/bin:/nix/store/64afbf35abi9z311mzkfykg2x8mhr362-coreutils-9.11/bin:/nix/store/pnd38c1w69ajjfmpsajbz7i72jd2i62v-cctools-binutils-darwin-wrapper-1010.6/bin:/nix/store/zhb8xrwn0mp0xk3argfbh8w73c4cipqs-cctools-binutils-darwin-1010.6/bin:/nix/store/wl602np9yz9kw3a9ydpn68nqd63g0xda-libiconv-115.100.1/bin:/nix/store/xn9rf7a8dpg0ff071ygv6jnd0qsprz0w-findutils-4.10.0/bin:/nix/store/adn8ag24sb8v4hzgzcpi3hv30ipvc2w4-diffutils-3.12/bin:/nix/store/yk5dl6gw8dcxa0cs8h46apnnyny6wc5a-gnused-4.10/bin:/nix/store/zgyaq3h73xfpbxh6v4bpy2y3xmw12mf7-gnugrep-3.12/bin:/nix/store/bl1xscq29p6k0l3pbzm4xqh9z051ya59-gawk-5.4.0/bin:/nix/store/zhgs28gv8wsl5pi51r5mbr3vka78knla-gnutar-1.35/bin:/nix/store/x3ilvhq614k15ahwxpmbj4xyf0b8llmx-gzip-1.14/bin:/nix/store/xv27n6b9mm5qnfzsaqr6sszcv2vxfab3-bzip2-1.0.8-bin/bin:/nix/store/kr71adf93rs30izqrsskc8mn0rw4xdsw-gnumake-4.4.1/bin:/nix/store/5vmd3cqj6skjajg0yj9jl8dsddwp0700-bash-5.3p9/bin:/nix/store/fipja65lkrhghslqa1nmx8axw3w68x22-patch-2.8/bin:/nix/store/790slmv9ax5sj4r1fgs7gfavjkh35qc6-xz-5.8.3-bin/bin:/nix/store/m1pg42infbv28xria3w8dl4z7aa2j5vj-file-5.48/bin
    /nix/store/yn81qpksaxk576qb807fsck5ch7zmj6c-clang-wrapper-21.1.8/bin/clang -x objective-c -arch arm64 -isysroot /nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk -mmacosx-version-min=11.5 -fmessage-length=0 -fdiagnostics-show-note-include-stack -fmacro-backtrace-limit=0 -DNS_BLOCK_ASSERTIONS=1 -fstrict-aliasing -fpascal-strings -Os -Wno-trigraphs -Wno-empty-body -Winfinite-recursion -Wdeprecated-declarations -Wno-missing-field-initializers -Wno-newline-eof -Wno-missing-prototypes -Wpointer-sign -Wswitch -Wno-four-char-constants -Wno-conversion -Wno-bool-conversion -Wno-constant-conversion -Wno-enum-conversion -Wno-int-conversion -Wno-sign-conversion -Wno-shorten-64-to-32 -Wno-missing-braces -Wparentheses -Wno-shadow -Wno-uninitialized -Wno-unknown-pragmas -Wno-unused-function -Wno-unused-label -Wno-unused-parameter -Wunused-value -Wunused-variable -Wno-deprecated-implementations -Wno-arc-repeated-use-of-weak -Wno-implicit-atomic-properties -Wprotocol -Wno-selector -Wno-strict-selector-match -Wno-undeclared-selector -I/nix/var/nix/builds/nix-38936-1638341974/source/Intermediates/Caffeine.build/Release/Caffeine.build/Caffeine.hmap -I/nix/var/nix/builds/nix-38936-1638341974/source/Products/Release/include -I/nix/var/nix/builds/nix-38936-1638341974/source/Intermediates/Caffeine.build/Release/Caffeine.build/DerivedSources/arm64 -I/nix/var/nix/builds/nix-38936-1638341974/source/Intermediates/Caffeine.build/Release/Caffeine.build/DerivedSources -F/nix/var/nix/builds/nix-38936-1638341974/source/Products/Release -MMD -MT dependencies -MF /nix/var/nix/builds/nix-38936-1638341974/source/Intermediates/Caffeine.build/Release/Caffeine.build/Objects-normal/arm64/main.d -c /nix/var/nix/builds/nix-38936-1638341974/source/main.m -o /nix/var/nix/builds/nix-38936-1638341974/source/Intermediates/Caffeine.build/Release/Caffeine.build/Objects-normal/arm64/main.o

Ld /nix/var/nix/builds/nix-38936-1638341974/source/Products/Release/Caffeine.app/Contents/MacOS/Caffeine normal arm64
    cd /nix/var/nix/builds/nix-38936-1638341974/source
    export DEVELOPER_DIR=/nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4
    export MACOSX_DEPLOYMENT_TARGET=11.5
    export PATH=/nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/usr/bin:/nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4/Platforms/MacOSX.platform/usr/local/bin:/nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4/Platforms/MacOSX.platform/usr/bin:/nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4/Platforms/MacOSX.platform/usr/local/bin:/nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4/Toolchains/XcodeDefault.xctoolchain/usr/bin:/nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4/Toolchains/XcodeDefault.xctoolchain/usr/libexec:/nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4/usr/bin:/nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4/usr/local/bin:/nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4/Tools:/nix/store/m1lf08cbjkwlra3bmz5rikkxs0520mgx-xcbuild-0.1.1-unstable-2019-11-20/bin:/nix/store/2wks0pigy47kr2hldrrmsin2fv8famn2-xcbuild-0.1.1-unstable-2019-11-20-xcrun/bin:/nix/store/yn81qpksaxk576qb807fsck5ch7zmj6c-clang-wrapper-21.1.8/bin:/nix/store/by209pw85kb3x9wq1dd70fbizx2rzw2x-clang-21.1.8/bin:/nix/store/64afbf35abi9z311mzkfykg2x8mhr362-coreutils-9.11/bin:/nix/store/pnd38c1w69ajjfmpsajbz7i72jd2i62v-cctools-binutils-darwin-wrapper-1010.6/bin:/nix/store/zhb8xrwn0mp0xk3argfbh8w73c4cipqs-cctools-binutils-darwin-1010.6/bin:/nix/store/wl602np9yz9kw3a9ydpn68nqd63g0xda-libiconv-115.100.1/bin:/nix/store/xn9rf7a8dpg0ff071ygv6jnd0qsprz0w-findutils-4.10.0/bin:/nix/store/adn8ag24sb8v4hzgzcpi3hv30ipvc2w4-diffutils-3.12/bin:/nix/store/yk5dl6gw8dcxa0cs8h46apnnyny6wc5a-gnused-4.10/bin:/nix/store/zgyaq3h73xfpbxh6v4bpy2y3xmw12mf7-gnugrep-3.12/bin:/nix/store/bl1xscq29p6k0l3pbzm4xqh9z051ya59-gawk-5.4.0/bin:/nix/store/zhgs28gv8wsl5pi51r5mbr3vka78knla-gnutar-1.35/bin:/nix/store/x3ilvhq614k15ahwxpmbj4xyf0b8llmx-gzip-1.14/bin:/nix/store/xv27n6b9mm5qnfzsaqr6sszcv2vxfab3-bzip2-1.0.8-bin/bin:/nix/store/kr71adf93rs30izqrsskc8mn0rw4xdsw-gnumake-4.4.1/bin:/nix/store/5vmd3cqj6skjajg0yj9jl8dsddwp0700-bash-5.3p9/bin:/nix/store/fipja65lkrhghslqa1nmx8axw3w68x22-patch-2.8/bin:/nix/store/790slmv9ax5sj4r1fgs7gfavjkh35qc6-xz-5.8.3-bin/bin:/nix/store/m1pg42infbv28xria3w8dl4z7aa2j5vj-file-5.48/bin
    /nix/store/yn81qpksaxk576qb807fsck5ch7zmj6c-clang-wrapper-21.1.8/bin/clang -arch arm64 -filelist /nix/var/nix/builds/nix-38936-1638341974/source/Intermediates/Caffeine.build/Release/Caffeine.build/Objects-normal/arm64/Caffeine.LinkFileList -mmacosx-version-min=11.5 -isysroot /nix/store/mxzgf8zlr2mbxrqp1ami2ixqsqpskv0w-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX14.4.sdk -Xlinker -rpath -Xlinker @executable_path/../Frameworks -fobjc-link-runtime -F/nix/var/nix/builds/nix-38936-1638341974/source/Products/Release -framework WebKit -framework ApplicationServices -framework Cocoa -framework IOKit -framework CoreServices -Xlinker -dependency_info -Xlinker /nix/var/nix/builds/nix-38936-1638341974/source/Intermediates/Caffeine.build/Release/Caffeine.build/Objects-normal/arm64/Caffeine_dependency_info.dat -o /nix/var/nix/builds/nix-38936-1638341974/source/Products/Release/Caffeine.app/Contents/MacOS/Caffeine
/nix/store/pnd38c1w69ajjfmpsajbz7i72jd2i62v-cctools-binutils-darwin-wrapper-1010.6/bin/ld: line 292: 40913 Trace/BPT trap: 5          /nix/store/zhb8xrwn0mp0xk3argfbh8w73c4cipqs-cctools-binutils-darwin-1010.6/bin/ld "@$responseFile"
clang: error: linker command failed with exit code 133 (use -v to see invocation)
```

### Additional context

_No response_

### System metadata

aarch64-darwin

### Notify maintainers

@emilytrau

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/540657
