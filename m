From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.7.12 -> 2.7.13
Date: Fri, 24 Apr 2026 11:54:49 +0000
Message-ID: <512734.c4312932368@nixpkgs.nixlore.dev>
In-Reply-To: <512734@nixpkgs.nixlore.dev>
References: <512734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512734#issuecomment-4312932368
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My deno GHA darwin build failed on rusty-v8
```
rusty-v8>   warning: failed to connect to jobserver from environment variable `CARGO_MAKEFLAGS="-j --jobserver-fds=5,6 --jobserver-auth=5,6"`: cannot open file descriptor 5 from the jobserver environment variable value: Bad file descriptor (os error 9)
rusty-v8>     |
rusty-v8>     = note: the build environment is likely misconfigured
rusty-v8> 
rusty-v8>   error: could not exec the linker `../../../../build/toolchain/apple/linker_driver.py`
rusty-v8>     |
rusty-v8>     = note: Operation not permitted (os error 1)
rusty-v8>     = note: env -u IPHONEOS_DEPLOYMENT_TARGET -u TVOS_DEPLOYMENT_TARGET -u XROS_DEPLOYMENT_TARGET LC_ALL="C" PATH="/nix/store/ykvn85qxw9m80qgd2w003v8zhk0s3cq0-rustc-1.94.1/lib/rustlib/aarch64-apple-darwin/bin:/nix/store/mlrgd5zljyrxl15ryn31w15w48f6yii5-cargo-1.94.1/bin:/nix/store/kh60kg4jzphs2y21p3xqw5qwihc2avns-cargo-auditable-0.7.2/bin:/nix/store/rwsbw420hcq148hifv7fga6r4g0k1dw8-clang-wrapper-21.1.8/bin:/nix/store/q87hv65x5q7fclsshw34i7i1nky8ml7x-clang-21.1.8/bin:/nix/store/nixxlz2dfdwmy6r8da5sas4nrnj7sq3z-coreutils-9.10/bin:/nix/store/xhglqa4ap2w8b9hinzmyw9jdbnn6h7k7-cctools-binutils-darwin-wrapper-1010.6/bin:/nix/store/h5zqjfvkcqdrh9mnnl9dql9fj1zawmsj-cctools-binutils-darwin-1010.6/bin:/nix/store/kwnbzccaiqi6iwdchcy6xc8br4x9hn0j-python3-3.13.12/bin:/nix/store/7693fhfqg2hddwl3kbbpinrdqdp71nq2-pkg-config-wrapper-0.29.2/bin:/nix/store/83lpn5vw2fwsrkqb957fy80d45xnrnas-lld-21.1.8/bin:/nix/store/5bygd1lg0k4df3pkwz9absccd3hkwpd8-xcbuild-0.1.1-unstable-2019-11-20/bin:/nix/store/ivz9d6lm8246s7nva10ng19q80yv2h0f-auditable-cargo-1.94.1/bin:/nix/store/ldg6i5q2wwb0j4nnd1939cn7hdlsf8xl-rustc-wrapper-1.94.1/bin:/nix/store/mlrgd5zljyrxl15ryn31w15w48f6yii5-cargo-1.94.1/bin:/nix/store/892nvs8jsym28198pvmxd9mnf204j3c9-xcbuild-0.1.1-unstable-2019-11-20-xcrun/bin:/nix/store/nixxlz2dfdwmy6r8da5sas4nrnj7sq3z-coreutils-9.10/bin:/nix/store/n97958y53ykgb2zlwa0sgq7crgi9lrgh-findutils-4.10.0/bin:/nix/store/ckx0pqn935algz20fpw2h588xr012mnh-diffutils-3.12/bin:/nix/store/k6894r7p4545j4sbsyq698pqjwa8vfkh-gnused-4.9/bin:/nix/store/sk1la8r8sa1rlb8m9kwy5hi29f58sjd9-gnugrep-3.12/bin:/nix/store/2yp79k76hcqpwprz6lmxdyd63hpzbkch-gawk-5.4.0/bin:/nix/store/z5c2rlpy5g8jgyz1l5ngf23ks3li9i10-gnutar-1.35/bin:/nix/store/g2ah5nmzbccw98m7q3v6xm839yhbp91x-gzip-1.14/bin:/nix/store/nk06qsgv7l6lpdp7p6jik8lrcrd8dk6b-bzip2-1.0.8-bin/bin:/nix/store/zcbp7z3zaagbm7rpk6hz5zb8qwd40v42-gnumake-4.4.1/bin:/nix/store/f700nj7wlwg441h39gkq29qbviy99sgq-bash-5.3p9/bin:/nix/store/pw3sxm8d1kw64gfvk4vy7ww6ykyg9l4r-patch-2.8/bin:/nix/store/fcnaawh32d0s9kg4h74kqxai3lhwhnfp-xz-5.8.3-bin/bin:/nix/store/wnbngm46r31nfwihyvi0q2qp5pz0saya-file-5.45/bin" SDKROOT="/nix/store/s2153qblp6ip6z8h41d8hf1i4nr2cfn1-apple-sdk-15.5/Platforms/MacOSX.platform/Developer/SDKs/MacOSX15.5.sdk" VSLANG="1033" ZERO_AR_DATE="1" "../../../../build/toolchain/apple/linker_driver.py" "/nix/build/nix-27256-1911650112/source/target/aarch64-apple-darwin/release/gn_out/clang_arm64_for_rust_host_build_tools/rustckvK5qq/symbols.o" "clang_arm64_for_rust_host_build_tools/icu_calendar_data_lib_v2_build_script.icu_calendar_data_lib_v2_build_script.b830fdd48016a320-cgu.0.rcgu.o" "clang_arm64_for_rust_host_build_tools/icu_calendar_data_lib_v2_build_script.23m027e8vcxgn85c1y3vs95no.rcgu.o" "/nix/store/ykvn85qxw9m80qgd2w003v8zhk0s3cq0-rustc-1.94.1/lib/rustlib/aarch64-apple-darwin/lib/libstd-9b4d940a1113b316.rlib" "/nix/store/ykvn85qxw9m80qgd2w003v8zhk0s3cq0-rustc-1.94.1/lib/rustlib/aarch64-apple-darwin/lib/libpanic_unwind-a154eaf349c2c124.rlib" "/nix/store/ykvn85qxw9m80qgd2w003v8zhk0s3cq0-rustc-1.94.1/lib/rustlib/aarch64-apple-darwin/lib/libobject-84cf984b5f257a60.rlib" "/nix/store/ykvn85qxw9m80qgd2w003v8zhk0s3cq0-rustc-1.94.1/lib/rustlib/aarch64-apple-darwin/lib/libmemchr-adc9ab4593019ed4.rlib" "/nix/store/ykvn85qxw9m80qgd2w003v8zhk0s3cq0-rustc-1.94.1/lib/rustlib/aarch64-apple-darwin/lib/libaddr2line-c76b43e9f2c25d16.rlib" "/nix/store/ykvn85qxw9m80qgd2w003v8zhk0s3cq0-rustc-1.94.1/lib/rustlib/aarch64-apple-darwin/lib/libgimli-3c823f17c90310e4.rlib" "/nix/store/ykvn85qxw9m80qgd2w003v8zhk0s3cq0-rustc-1.94.1/lib/rustlib/aarch64-apple-darwin/lib/libcfg_if-b7f6961e9a9721a5.rlib" "/nix/store/ykvn85qxw9m80qgd2w003v8zhk0s3cq0-rustc-1.94.1/lib/rustlib/aarch64-apple-darwin/lib/librustc_demangle-dac70d5c8ffd2815.rlib" "/nix/store/ykvn85qxw9m80qgd2w003v8zhk0s3cq0-rustc-1.94.1/lib/rustlib/aarch64-apple-darwin/lib/libstd_detect-29f92408fd1dfbab.rlib" "/nix/store/ykvn85qxw9m80qgd2w003v8zhk0s3cq0-rustc-1.94.1/lib/rustlib/aarch64-apple-darwin/lib/libhashbrown-fff5534785338c6e.rlib" "/nix/store/ykvn85qxw9m80qgd2w003v8zhk0s3cq0-rustc-1.94.1/lib/rustlib/aarch64-apple-darwin/lib/librustc_std_workspace_alloc-1ca3ad59ac4cef57.rlib" "/nix/store/ykvn85qxw9m80qgd2w003v8zhk0s3cq0-rustc-1.94.1/lib/rustlib/aarch64-apple-darwin/lib/libminiz_oxide-52bcd3daa6180d67.rlib" "/nix/store/ykvn85qxw9m80qgd2w003v8zhk0s3cq0-rustc-1.94.1/lib/rustlib/aarch64-apple-darwin/lib/libadler2-31b407e6d7e2501c.rlib" "/nix/store/ykvn85qxw9m80qgd2w003v8zhk0s3cq0-rustc-1.94.1/lib/rustlib/aarch64-apple-darwin/lib/libunwind-fa02b8dac58fd612.rlib" "/nix/store/ykvn85qxw9m80qgd2w003v8zhk0s3cq0-rustc-1.94.1/lib/rustlib/aarch64-apple-darwin/lib/liblibc-dc4f602277497851.rlib" "/nix/store/ykvn85qxw9m80qgd2w003v8zhk0s3cq0-rustc-1.94.1/lib/rustlib/aarch64-apple-darwin/lib/librustc_std_workspace_core-c3bf257d469b2407.rlib" "/nix/store/ykvn85qxw9m80qgd2w003v8zhk0s3cq0-rustc-1.94.1/lib/rustlib/aarch64-apple-darwin/lib/liballoc-556dfdfa88bf60b7.rlib" "/nix/store/ykvn85qxw9m80qgd2w003v8zhk0s3cq0-rustc-1.94.1/lib/rustlib/aarch64-apple-darwin/lib/libcore-c2d0a4c73d62efe7.rlib" "/nix/store/ykvn85qxw9m80qgd2w003v8zhk0s3cq0-rustc-1.94.1/lib/rustlib/aarch64-apple-darwin/lib/libcompiler_builtins-cf50864f23e28604.rlib" "-lSystem" "-lc" "-lm" "-arch" "arm64" "-mmacosx-version-min=14.0.0" "-o" "clang_arm64_for_rust_host_build_tools/icu_calendar_data_lib_v2_build_script" "-Wl,-dead_strip" "-Wcrl,driver,../../../../../../../store/3k82fwcmdain809gl0589fsglcd73pmd-rusty-v8-llvm-toolchain/bin/clang++" "-Wcrl,strippath,../../../../../../../store/3k82fwcmdain809gl0589fsglcd73pmd-rusty-v8-llvm-toolchain/bin/llvm-strip" "-Wcrl,installnametoolpath,../../../../../../../store/3k82fwcmdain809gl0589fsglcd73pmd-rusty-v8-llvm-toolchain/bin/llvm-install-name-tool" "--target=arm64-apple-macos" "-Wl,-fixup_chains" "-no-canonical-prefixes" "-Wl,-dead_strip" "-nostdlib++" "-isysroot" "../../../../../../../store/s2153qblp6ip6z8h41d8hf1i4nr2cfn1-apple-sdk-15.5/Platforms/MacOSX.platform/Developer/SDKs/MacOSX15.5.sdk" "-mmacos-version-min=14.0" "-fuse-ld=lld" "-Wl,-fatal_warnings" "-Wl,--icf=all" "-Wl,--color-diagnostics" "-Wl,--strict-auto-link" "-Wl,--no-call-graph-profile-sort" "-Wl,-ObjC" "-Wl,--no-warn-duplicate-rpath" "-Wl,-no_warn_duplicate_libraries" "clang_arm64_for_rust_host_build_tools/prebuilt_rustc_sysroot/lib/rustlib/aarch64-apple-darwin/lib/libstd.rlib" "clang_arm64_for_rust_host_build_tools/prebuilt_rustc_sysroot/lib/rustlib/aarch64-apple-darwin/lib/liballoc.rlib" "clang_arm64_for_rust_host_build_tools/prebuilt_rustc_sysroot/lib/rustlib/aarch64-apple-darwin/lib/libcfg_if.rlib" "clang_arm64_for_rust_host_build_tools/prebuilt_rustc_sysroot/lib/rustlib/aarch64-apple-darwin/lib/libcompiler_builtins.rlib" "clang_arm64_for_rust_host_build_tools/prebuilt_rustc_sysroot/lib/rustlib/aarch64-apple-darwin/lib/libcore.rlib" "clang_arm64_for_rust_host_build_tools/prebuilt_rustc_sysroot/lib/rustlib/aarch64-apple-darwin/lib/libgetopts.rlib" "clang_arm64_for_rust_host_build_tools/prebuilt_rustc_sysroot/lib/rustlib/aarch64-apple-darwin/lib/libhashbrown.rlib" "clang_arm64_for_rust_host_build_tools/prebuilt_rustc_sysroot/lib/rustlib/aarch64-apple-darwin/lib/libpanic_abort.rlib" "clang_arm64_for_rust_host_build_tools/prebuilt_rustc_sysroot/lib/rustlib/aarch64-apple-darwin/lib/librustc_demangle.rlib" "clang_arm64_for_rust_host_build_tools/prebuilt_rustc_sysroot/lib/rustlib/aarch64-apple-darwin/lib/libstd_detect.rlib" "clang_arm64_for_rust_host_build_tools/prebuilt_rustc_sysroot/lib/rustlib/aarch64-apple-darwin/lib/libtest.rlib" "clang_arm64_for_rust_host_build_tools/prebuilt_rustc_sysroot/lib/rustlib/aarch64-apple-darwin/lib/libunwind.rlib" "clang_arm64_for_rust_host_build_tools/prebuilt_rustc_sysroot/lib/rustlib/aarch64-apple-darwin/lib/libaddr2line.rlib" "clang_arm64_for_rust_host_build_tools/prebuilt_rustc_sysroot/lib/rustlib/aarch64-apple-darwin/lib/libgimli.rlib" "clang_arm64_for_rust_host_build_tools/prebuilt_rustc_sysroot/lib/rustlib/aarch64-apple-darwin/lib/liblibc.rlib" "clang_arm64_for_rust_host_build_tools/prebuilt_rustc_sysroot/lib/rustlib/aarch64-apple-darwin/lib/libmemchr.rlib" "clang_arm64_for_rust_host_build_tools/prebuilt_rustc_sysroot/lib/rustlib/aarch64-apple-darwin/lib/libminiz_oxide.rlib" "clang_arm64_for_rust_host_build_tools/prebuilt_rustc_sysroot/lib/rustlib/aarch64-apple-darwin/lib/libobject.rlib" "clang_arm64_for_rust_host_build_tools/prebuilt_rustc_sysroot/lib/rustlib/aarch64-apple-darwin/lib/libproc_macro.rlib" "clang_arm64_for_rust_host_build_tools/prebuilt_rustc_sysroot/lib/rustlib/aarch64-apple-darwin/lib/libadler2.rlib" "/nix/store/3k82fwcmdain809gl0589fsglcd73pmd-rusty-v8-llvm-toolchain/lib/clang/21/lib/darwin/libclang_rt.osx.a"
rusty-v8> 
rusty-v8>   error: aborting due to 1 previous error
rusty-v8> 
rusty-v8>   NOTE: To apply machine-applicable fix suggestions (if any), run: build/rust/apply_fixes.py target/aarch64-apple-darwin/release/gn_out rustc clang_arm64_for_rust_host_build_tools/obj/third_party/rust/icu_calendar_data/v2/icu_calendar_data_lib_v2_build_script.rustflags.json
rusty-v8>   [475/2367] CXX obj/v8/v8_libbase/platform-darwin.o
rusty-v8>   Warning: supplying the --target arm64-apple-macos != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
rusty-v8>   In file included from <built-in>:551:
rusty-v8>   <command line>:8:9: warning: '_LIBCPP_HARDENING_MODE' macro redefined [-Wmacro-redefined]
rusty-v8>       8 | #define _LIBCPP_HARDENING_MODE _LIBCPP_HARDENING_MODE_EXTENSIVE
rusty-v8>         |         ^
rusty-v8>   <command line>:1:9: note: previous definition is here
rusty-v8>       1 | #define _LIBCPP_HARDENING_MODE _LIBCPP_HARDENING_MODE_FAST
rusty-v8>         |         ^
rusty-v8>   1 warning generated.
rusty-v8>   [476/2367] CXX obj/buildtools/third_party/libc++/libc++/algorithm.o
rusty-v8>   Warning: supplying the --target arm64-apple-macos != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
rusty-v8>   In file included from <built-in>:555:
rusty-v8>   <command line>:6:9: warning: '_LIBCPP_HARDENING_MODE' macro redefined [-Wmacro-redefined]
rusty-v8>       6 | #define _LIBCPP_HARDENING_MODE _LIBCPP_HARDENING_MODE_EXTENSIVE
rusty-v8>         |         ^
rusty-v8>   <command line>:1:9: note: previous definition is here
rusty-v8>       1 | #define _LIBCPP_HARDENING_MODE _LIBCPP_HARDENING_MODE_FAST
rusty-v8>         |         ^
rusty-v8>   1 warning generated.
rusty-v8>   ninja: build stopped: subcommand failed.
rusty-v8> 
rusty-v8>   --- stderr
rusty-v8> 
rusty-v8>   thread 'main' (323325) panicked at build.rs:1117:3:
rusty-v8>   assertion failed: ninja(&gn_out_dir, maybe_env).arg(target).status().unwrap().success()
rusty-v8>   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
error: Cannot build '/nix/store/8xxk1mhqkiz3dbawfhh27600h6cyqijy-rusty-v8-147.2.1.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/xmmv5snhzdhqm19hm2mygwjvrdjkpl2a-rusty-v8-147.2.1
       Last 25 log lines:
       >   In file included from <built-in>:551:
       >   <command line>:8:9: warning: '_LIBCPP_HARDENING_MODE' macro redefined [-Wmacro-redefined]
       >       8 | #define _LIBCPP_HARDENING_MODE _LIBCPP_HARDENING_MODE_EXTENSIVE
       >         |         ^
       >   <command line>:1:9: note: previous definition is here
       >       1 | #define _LIBCPP_HARDENING_MODE _LIBCPP_HARDENING_MODE_FAST
       >         |         ^
       >   1 warning generated.
       >   [476/2367] CXX obj/buildtools/third_party/libc++/libc++/algorithm.o
       >   Warning: supplying the --target arm64-apple-macos != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
       >   In file included from <built-in>:555:
       >   <command line>:6:9: warning: '_LIBCPP_HARDENING_MODE' macro redefined [-Wmacro-redefined]
       >       6 | #define _LIBCPP_HARDENING_MODE _LIBCPP_HARDENING_MODE_EXTENSIVE
       >         |         ^
       >   <command line>:1:9: note: previous definition is here
       >       1 | #define _LIBCPP_HARDENING_MODE _LIBCPP_HARDENING_MODE_FAST
       >         |         ^
       >   1 warning generated.
       >   ninja: build stopped: subcommand failed.
       >
       >   --- stderr
       >
       >   thread 'main' (323325) panicked at build.rs:1117:3:
       >   assertion failed: ninja(&gn_out_dir, maybe_env).arg(target).status().unwrap().success()
       >   note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
       For full logs, run:
         nix log /nix/store/8xxk1mhqkiz3dbawfhh27600h6cyqijy-rusty-v8-147.2.1.drv

```
Looks funky. Maybe something about GHA or due to sandbox=relaxed
