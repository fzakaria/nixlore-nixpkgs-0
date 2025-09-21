From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: graalvmPackages.graalvm-oracle
Date: Sun, 21 Sep 2025 00:07:44 +0000
Message-ID: <444804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444804
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

build it

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
graalvm-oracle> searching for dependencies of /nix/store/dzri5mg111kf3b5xdyv1rs1x5009f18b-graalvm-oracle-25/lib/libdt_socket.so
graalvm-oracle> searching for dependencies of /nix/store/dzri5mg111kf3b5xdyv1rs1x5009f18b-graalvm-oracle-25/lib/libsctp.so
graalvm-oracle>     libjava.so -> found: /nix/store/dzri5mg111kf3b5xdyv1rs1x5009f18b-graalvm-oracle-25/lib
graalvm-oracle>     libnet.so -> found: /nix/store/dzri5mg111kf3b5xdyv1rs1x5009f18b-graalvm-oracle-25/lib
graalvm-oracle> setting RPATH to: /nix/store/dzri5mg111kf3b5xdyv1rs1x5009f18b-graalvm-oracle-25/lib
graalvm-oracle> searching for dependencies of /nix/store/dzri5mg111kf3b5xdyv1rs1x5009f18b-graalvm-oracle-25/lib/libsplashscreen.so
graalvm-oracle>     libz.so.1 -> found: /nix/store/09sifcahf0j1xnw80k9l33jzcs1p2qbw-zlib-1.3.1/lib
graalvm-oracle>     libX11.so.6 -> found: /nix/store/wfna2fx4023769504rjzgn0mz0m6bc0c-libx11-1.8.12/lib
graalvm-oracle>     libXext.so.6 -> found: /nix/store/vqviqi56cf6wri18bscgxgx45lwb6mgc-libxext-1.3.6/lib
graalvm-oracle> setting RPATH to: /nix/store/09sifcahf0j1xnw80k9l33jzcs1p2qbw-zlib-1.3.1/lib:/nix/store/wfna2fx4023769504rjzgn0mz0m6bc0c-libx11-1.8.12/lib:/nix/store/vqviqi56cf6wri18bscgxgx45lwb6mgc-libxext-1.3.6/lib
graalvm-oracle> searching for dependencies of /nix/store/1h9xj1y2di2rhj2ppckvnk695s1pxvpf-graalvm-oracle-25/lib/libjli.so
graalvm-oracle>     libz.so.1 -> found: /nix/store/09sifcahf0j1xnw80k9l33jzcs1p2qbw-zlib-1.3.1/lib
graalvm-oracle> setting RPATH to: /nix/store/09sifcahf0j1xnw80k9l33jzcs1p2qbw-zlib-1.3.1/lib
graalvm-oracle> searching for dependencies of /nix/store/dzri5mg111kf3b5xdyv1rs1x5009f18b-graalvm-oracle-25/lib/libjsig.so
graalvm-oracle> searching for dependencies of /nix/store/dzri5mg111kf3b5xdyv1rs1x5009f18b-graalvm-oracle-25/lib/libmanagement.so
graalvm-oracle>     libjava.so -> found: /nix/store/dzri5mg111kf3b5xdyv1rs1x5009f18b-graalvm-oracle-25/lib
graalvm-oracle>     libjvm.so -> found: /nix/store/dzri5mg111kf3b5xdyv1rs1x5009f18b-graalvm-oracle-25/lib/server
graalvm-oracle> setting RPATH to: /nix/store/dzri5mg111kf3b5xdyv1rs1x5009f18b-graalvm-oracle-25/lib:/nix/store/dzri5mg111kf3b5xdyv1rs1x5009f18b-graalvm-oracle-25/lib/server
graalvm-oracle> searching for dependencies of /nix/store/1h9xj1y2di2rhj2ppckvnk695s1pxvpf-graalvm-oracle-25/lib/server/libjsig.so
graalvm-oracle> searching for dependencies of /nix/store/1h9xj1y2di2rhj2ppckvnk695s1pxvpf-graalvm-oracle-25/lib/server/libjvm.so
graalvm-oracle> searching for dependencies of /nix/store/dzri5mg111kf3b5xdyv1rs1x5009f18b-graalvm-oracle-25/lib/server/libjvm.so
graalvm-oracle> searching for dependencies of /nix/store/dzri5mg111kf3b5xdyv1rs1x5009f18b-graalvm-oracle-25/lib/server/libjsig.so
graalvm-oracle> setting interpreter of /nix/store/1h9xj1y2di2rhj2ppckvnk695s1pxvpf-graalvm-oracle-25/lib/svm/bin/native-image
graalvm-oracle> setting interpreter of /nix/store/dzri5mg111kf3b5xdyv1rs1x5009f18b-graalvm-oracle-25/lib/svm/bin/native-image
graalvm-oracle> searching for dependencies of /nix/store/1h9xj1y2di2rhj2ppckvnk695s1pxvpf-graalvm-oracle-25/lib/svm/bin/native-image
graalvm-oracle>     libz.so.1 -> found: /nix/store/09sifcahf0j1xnw80k9l33jzcs1p2qbw-zlib-1.3.1/lib
graalvm-oracle> setting RPATH to: /nix/store/09sifcahf0j1xnw80k9l33jzcs1p2qbw-zlib-1.3.1/lib
graalvm-oracle> searching for dependencies of /nix/store/dzri5mg111kf3b5xdyv1rs1x5009f18b-graalvm-oracle-25/lib/svm/bin/native-image
graalvm-oracle>     libz.so.1 -> found: /nix/store/09sifcahf0j1xnw80k9l33jzcs1p2qbw-zlib-1.3.1/lib
graalvm-oracle> setting RPATH to: /nix/store/09sifcahf0j1xnw80k9l33jzcs1p2qbw-zlib-1.3.1/lib
graalvm-oracle> searching for dependencies of /nix/store/1h9xj1y2di2rhj2ppckvnk695s1pxvpf-graalvm-oracle-25/lib/svm/builder/lib/libreporterchelper.so
graalvm-oracle> searching for dependencies of /nix/store/1h9xj1y2di2rhj2ppckvnk695s1pxvpf-graalvm-oracle-25/lib/svm/profile_inference/onnx/native/libonnxruntime4j_jni.so
graalvm-oracle>     libonnxruntime.so.1 -> not found!
graalvm-oracle> searching for dependencies of /nix/store/dzri5mg111kf3b5xdyv1rs1x5009f18b-graalvm-oracle-25/lib/svm/profile_inference/onnx/native/libonnxruntime.so
graalvm-oracle>     libstdc++.so.6 -> found: /nix/store/41ym1jm1b7j3rhglk82gwg9jml26z1km-gcc-14.3.0-lib/lib
graalvm-oracle>     libgcc_s.so.1 -> found: /nix/store/8zm936ys1dkqv2710j0w09r2mk0kj5n9-gcc-14.3.0-libgcc/lib
graalvm-oracle> setting RPATH to: /nix/store/41ym1jm1b7j3rhglk82gwg9jml26z1km-gcc-14.3.0-lib/lib:/nix/store/8zm936ys1dkqv2710j0w09r2mk0kj5n9-gcc-14.3.0-libgcc/lib
graalvm-oracle> searching for dependencies of /nix/store/1h9xj1y2di2rhj2ppckvnk695s1pxvpf-graalvm-oracle-25/lib/svm/profile_inference/onnx/native/libonnxruntime.so
graalvm-oracle>     libstdc++.so.6 -> found: /nix/store/41ym1jm1b7j3rhglk82gwg9jml26z1km-gcc-14.3.0-lib/lib
graalvm-oracle>     libgcc_s.so.1 -> found: /nix/store/8zm936ys1dkqv2710j0w09r2mk0kj5n9-gcc-14.3.0-libgcc/lib
graalvm-oracle> setting RPATH to: /nix/store/41ym1jm1b7j3rhglk82gwg9jml26z1km-gcc-14.3.0-lib/lib:/nix/store/8zm936ys1dkqv2710j0w09r2mk0kj5n9-gcc-14.3.0-libgcc/lib
graalvm-oracle> searching for dependencies of /nix/store/dzri5mg111kf3b5xdyv1rs1x5009f18b-graalvm-oracle-25/lib/svm/profile_inference/onnx/native/libonnxruntime4j_jni.so
graalvm-oracle>     libonnxruntime.so.1 -> not found!
graalvm-oracle> auto-patchelf: 1 dependencies could not be satisfied
graalvm-oracle> warn: auto-patchelf ignoring missing libonnxruntime.so.1 wanted by /nix/store/1h9xj1y2di2rhj2ppckvnk695s1pxvpf-graalvm-oracle-25/lib/svm/profile_inference/onnx/native/libonnxruntime4j_jni.so
graalvm-oracle> searching for dependencies of /nix/store/dzri5mg111kf3b5xdyv1rs1x5009f18b-graalvm-oracle-25/lib/svm/builder/lib/libreporterchelper.so
graalvm-oracle> auto-patchelf: 1 dependencies could not be satisfied
graalvm-oracle> error: auto-patchelf could not satisfy dependency libonnxruntime.so.1 wanted by /nix/store/dzri5mg111kf3b5xdyv1rs1x5009f18b-graalvm-oracle-25/lib/svm/profile_inference/onnx/native/libonnxruntime4j_jni.so
graalvm-oracle> auto-patchelf failed to find all the required dependencies.
graalvm-oracle> Add the missing dependencies to --libs or use `--ignore-missing="foo.so.1 bar.so etc.so"`.
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.7-cachyos, NixOS, 25.11 (Xantusia), 25.11.20250919.8eaee11`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Determinate Nix 3.11.2) 2.31.1`
 - nixpkgs: `/nix/store/wn3wblni1cm7plb1dvakqcmr31szqdgn-source`



### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/444804
