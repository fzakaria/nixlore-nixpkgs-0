From: "brianmay" <brianmay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bazel [darwin]
Date: Thu, 18 Dec 2025 03:30:41 +0000
Message-ID: <471868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471868
X-GitHub-Login: brianmay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

Try to use bazel on darwin

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/313301980

### Relevant log output

```console
error: Cannot build '/nix/store/6m0nz1w8q5zn2b6fcbc9jx62qqqk6lyj-bazel-7.6.0.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/4h17dwpyhq0i9gfw9fkl6q8cg74yi17v-bazel-7.6.0
       Last 25 log lines:
       >   exec env - \
       >     PATH=/nix/store/bb2dww8j5afza69c8drndbxcz6b1cf2v-python3-3.13.9/bin:/nix/store/d2mm9j011sf24n7pvsdpyy7i695klcvy-unzip-6.0/bin:/nix/store/j62l3fw4bzvzzhsg70rvx7k8r4mga4zw-which-2.23/bin:/nix/store/18865rr18s382dbd06jld0dlskl37c5h-zip-3.0/bin:/nix/store/4k2nfrxl0iak562hgqq3hbc179ph226l-cctools-1010.6/bin:/nix/store/fjx7zkvsqwcbix30rsd33v14v8a7pvly-clang-wrapper-21.1.2/bin:/nix/store/w0nd6h2fpb2h1pjxkjjky921431clqjs-clang-21.1.2/bin:/nix/store/ils5nvqqb17q5m9nzqv60yyybinhm7fi-coreutils-9.8/bin:/nix/store/bl4avlfh78g9qdhbqbnwxdll3ffddyn6-cctools-binutils-darwin-wrapper-1010.6/bin:/nix/store/pyvg7bhxz9cffazalbnkz98r6fw1xd25-cctools-binutils-darwin-1010.6/bin:/nix/store/kmsnd4r3nkshgsw1b6rmc33irs5h675y-xcbuild-0.1.1-unstable-2019-11-20-xcrun/bin:/nix/store/a1ngfcdiima6ihnsf969mrpdf2aw6j2q-zulu-ca-jdk-21.0.8/bin:/nix/store/lzvvswppvncl0mnxavv1p01dk3fs0kz3-bash/bin:/nix/store/0ljvlq19cf1yw7dnapi6m9qy4bm4w8w5-bash-interactive-5.3p3/bin:/nix/store/117hpmi1z0jbl1n4f48v3x4wr8k0a6qi-diffutils-3.12/bin:/nix/store/xpgqhfi8bg68c4r7gchfi7ws84dj94fx-file-5.45/bin:/nix/store/8wx3lsvmhk0d0xr5wn2wwfqkzdcxh3s4-findutils-4.10.0/bin:/nix/store/nk1gzi7x8s3k2r55xlfynhaklylf677z-gawk-5.3.2/bin:/nix/store/rapjgwh64fzkkk8zgfflf13762i2qabi-gnugrep-3.12/bin:/nix/store/jb64lm1pkdsdz2cbl96gi9w1bifmhfk0-patch-2.8/bin:/nix/store/sww9fgrj6gfi91f8fsv95n7sviy56frx-gnused-4.9/bin:/nix/store/7672ldq8bgx3hlaz20lq3787bdyhi9jv-gnutar-1.35/bin:/nix/store/lhjf29hzjsj1zglqy0a3iwqg1bw5ldlx-gzip-1.14/bin:/nix/store/vkkqsmk1mcskjp5s11vjqx18z7i07jvi-libiconv-109.100.2/bin:/nix/store/ils5nvqqb17q5m9nzqv60yyybinhm7fi-coreutils-9.8/bin:/nix/store/8wx3lsvmhk0d0xr5wn2wwfqkzdcxh3s4-findutils-4.10.0/bin:/nix/store/117hpmi1z0jbl1n4f48v3x4wr8k0a6qi-diffutils-3.12/bin:/nix/store/sww9fgrj6gfi91f8fsv95n7sviy56frx-gnused-4.9/bin:/nix/store/rapjgwh64fzkkk8zgfflf13762i2qabi-gnugrep-3.12/bin:/nix/store/nk1gzi7x8s3k2r55xlfynhaklylf677z-gawk-5.3.2/bin:/nix/store/7672ldq8bgx3hlaz20lq3787bdyhi9jv-gnutar-1.35/bin:/nix/store/lhjf29hzjsj1zglqy0a3iwqg1bw5ldlx-gzip-1.14/bin:/nix/store/lpv8wmzkbqjwlaigx233a9v08gpnlm02-bzip2-1.0.8-bin/bin:/nix/store/w7yhbfr6jbl3al7cindy5pc1m21ccdzg-gnumake-4.4.1/bin:/nix/store/j0cnvbcz1yi9k2xmpi0r63641whp9wx9-bash-5.3p3/bin:/nix/store/1nzqs3gkn8scid0zxjcgwf1v9gz4w4zj-patch-2.8/bin:/nix/store/v9jklyv4ps6gv3fzlgzxrq0c01x6jd8v-xz-5.8.1-bin/bin:/nix/store/xpgqhfi8bg68c4r7gchfi7ws84dj94fx-file-5.45/bin \
       >     PWD=/proc/self/cwd \
       >   external/bazel_tools~cc_configure_extension~local_config_cc/cc_wrapper.sh -U_FORTIFY_SOURCE -fstack-protector -Wall -Wthread-safety -Wself-assign -Wunused-but-set-parameter -Wno-free-nonheap-object -fcolor-diagnostics -fno-omit-frame-pointer -g0 -O2 '-D_FORTIFY_SOURCE=1' -DNDEBUG -ffunction-sections -fdata-sections '-std=c++14' -MD -MF bazel-out/darwin_arm64-opt/bin/src/main/native/_objs/libunix_jni.so/unix_jni.d '-frandom-seed=bazel-out/darwin_arm64-opt/bin/src/main/native/_objs/libunix_jni.so/unix_jni.o' -DBLAZE_OPENSOURCE -iquote . -iquote bazel-out/darwin_arm64-opt/bin -iquote external/blake3~ -iquote bazel-out/darwin_arm64-opt/bin/external/blake3~ -isystem src/main/native -isystem bazel-out/darwin_arm64-opt/bin/src/main/native -isystem external/blake3~ -isystem bazel-out/darwin_arm64-opt/bin/external/blake3~ '-mmacosx-version-min=10.11' -fPIC '-DBLAZE_JAVA_CPU=k8' -no-canonical-prefixes -Wno-builtin-macro-redefined '-D__DATE__="redacted"' '-D__TIMESTAMP__="redacted"' '-D__TIME__="redacted"' -c src/main/native/unix_jni.cc -o bazel-out/darwin_arm64-opt/bin/src/main/native/_objs/libunix_jni.so/unix_jni.o)
       > # Configuration: 6f42a849aa274417961946272feaceb750ce089208034f342b238eb2cee70c30
       > # Execution platform: //:default_host_platform
       > src/main/native/unix_jni.cc:512:7: error: 'utimensat' is only available on macOS 10.13 or newer [-Werror,-Wunguarded-availability-new]
       >   512 |   if (::utimensat(AT_FDCWD, path_chars, times, 0) == -1) {
       >       |       ^~~~~~~~~~~
       > /nix/store/xkrh0na6xcp969d28w4w6y7sa5z6pgry-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/sys/stat.h:402:9: note: 'utimensat' has been marked as being introduced in macOS 10.13 here, but the deployment target is macOS 10.11.0
       >   402 | int     utimensat(int __fd, const char *__path, const struct timespec __times[2],
       >       |         ^
       > src/main/native/unix_jni.cc:512:7: note: enclose 'utimensat' in a __builtin_available check to silence this warning
       >   512 |   if (::utimensat(AT_FDCWD, path_chars, times, 0) == -1) {
       >       |       ^~~~~~~~~~~
       >   513 |     PostException(env, errno, path_chars);
       >   514 |   }
       >       | 
       > 1 error generated.
       > [1,137 / 4,351] checking cached actions
       > INFO: Elapsed time: 49.944s, Critical Path: 17.69s
       > INFO: 1137 processes: 841 internal, 251 local, 45 worker.
       > ERROR: Build did NOT complete successfully
       > 
       > ERROR: Could not build Bazel
       For full logs, run:
         nix log /nix/store/6m0nz1w8q5zn2b6fcbc9jx62qqqk6lyj-bazel-7.6.0.drv
error: Cannot build '/nix/store/9cnyab7d6wyhclbywvfccydpnpqkqqq8-devenv-shell-env.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/wliilr4zsyn6zmvf340y4mg41ri84b7k-devenv-shell-env
```

### Additional context

Possibly already fixed in unstable??? Not sure here. Need it working on nixos 25.11.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.1.0, macOS 26.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/1zl8xlqdcqrrc2mw5hh181wqnjzg9vhw-source`



### Notify maintainers

@mboes @uri-canva @avdv @olebedev @groodt @aherrmann @ylecornec @boltzmannrain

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
GitHub: https://github.com/NixOS/nixpkgs/issues/471868
