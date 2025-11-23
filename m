From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: graalvmPackages.graalvm-oracle
Date: Sun, 23 Nov 2025 05:04:07 +0000
Message-ID: <444804.c3567487399@nixpkgs.nixlore.dev>
In-Reply-To: <444804@nixpkgs.nixlore.dev>
References: <444804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444804#issuecomment-3567487399
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

notify @bennyandresen @hlolli @glittershark @ericdallo

```
.
graalvm-oracle> ========================================================================================================================
graalvm-oracle> GraalVM Native Image: Generating 'helloworld' (executable)...
graalvm-oracle> ========================================================================================================================
graalvm-oracle> For detailed information and explanations on the build output, visit:
graalvm-oracle> https://github.com/oracle/graal/blob/master/docs/reference-manual/native-image/BuildOutput.md
graalvm-oracle> ------------------------------------------------------------------------------------------------------------------------
graalvm-oracle> searching for dependencies of /nix/store/w71r85dxynn489kg2vanvcf74lzr4syv-graalvm-oracle-25/lib/libjava.so
graalvm-oracle>     libjvm.so -> found: /nix/store/w71r85dxynn489kg2vanvcf74lzr4syv-graalvm-oracle-25/lib/server
graalvm-oracle> setting RPATH to: /nix/store/w71r85dxynn489kg2vanvcf74lzr4syv-graalvm-oracle-25/lib/server
graalvm-oracle> searching for dependencies of /nix/store/w71r85dxynn489kg2vanvcf74lzr4syv-graalvm-oracle-25/lib/server/libjvm.so
graalvm-oracle> searching for dependencies of /nix/store/w71r85dxynn489kg2vanvcf74lzr4syv-graalvm-oracle-25/lib/server/libjsig.so
graalvm-oracle> setting interpreter of /nix/store/w71r85dxynn489kg2vanvcf74lzr4syv-graalvm-oracle-25/lib/svm/bin/native-image
graalvm-oracle> searching for dependencies of /nix/store/w71r85dxynn489kg2vanvcf74lzr4syv-graalvm-oracle-25/lib/svm/bin/native-image
graalvm-oracle>     libz.so.1 -> found: /nix/store/l7xwm1f6f3zj2x8jwdbi8gdyfbx07sh7-zlib-1.3.1/lib
graalvm-oracle> setting RPATH to: /nix/store/l7xwm1f6f3zj2x8jwdbi8gdyfbx07sh7-zlib-1.3.1/lib
graalvm-oracle> searching for dependencies of /nix/store/w71r85dxynn489kg2vanvcf74lzr4syv-graalvm-oracle-25/lib/svm/builder/lib/libreporterchelper.so
graalvm-oracle> searching for dependencies of /nix/store/w71r85dxynn489kg2vanvcf74lzr4syv-graalvm-oracle-25/lib/svm/profile_inference/onnx/native/libonnxruntime.so
graalvm-oracle>     libstdc++.so.6 -> found: /nix/store/xm08aqdd7pxcdhm0ak6aqb1v7hw5q6ri-gcc-14.3.0-lib/lib
graalvm-oracle>     libgcc_s.so.1 -> found: /nix/store/shs2lyjm5yv7fmg4pwyvrlv9zr4macmv-gcc-14.3.0-libgcc/lib
graalvm-oracle> setting RPATH to: /nix/store/xm08aqdd7pxcdhm0ak6aqb1v7hw5q6ri-gcc-14.3.0-lib/lib:/nix/store/shs2lyjm5yv7fmg4pwyvrlv9zr4macmv-gcc-14.3.0-libgcc/lib
graalvm-oracle> searching for dependencies of /nix/store/w71r85dxynn489kg2vanvcf74lzr4syv-graalvm-oracle-25/lib/svm/profile_inference/onnx/native/libonnxruntime4j_jni.so
graalvm-oracle>     libonnxruntime.so.1 -> not found!
graalvm-oracle> auto-patchelf: 1 dependencies could not be satisfied
graalvm-oracle> error: auto-patchelf could not satisfy dependency libonnxruntime.so.1 wanted by /nix/store/w71r85dxynn489kg2vanvcf74lzr4syv-graalvm-oracle-25/lib/svm/profile_inference/onnx/native/libonnxruntime4j_jni.so
graalvm-oracle> auto-patchelf failed to find all the required dependencies.
graalvm-oracle> Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
error: Cannot build '/nix/store/vxxbwaddxmd05g00ja24gsn6z0w8ylhy-graalvm-oracle-25.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/w71r85dxynn489kg2vanvcf74lzr4syv-graalvm-oracle-25
```
