From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: zed-editor
Date: Thu, 16 Apr 2026 13:10:32 +0000
Message-ID: <510586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510586
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix-shell -p zed-editor`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/326414483

### Relevant log output
```console
error: linking with `/nix/store/waack2w5n0208w1qy7pxnwxbsq2n26vm-gcc-wrapper-15.2.0/bin/cc` failed: exit status: 1
  |
  = note:  "/nix/store/waack2w5n0208w1qy7pxnwxbsq2n26vm-gcc-wrapper-15.2.0/bin/cc" "-Wl,--version-script=/build/source/target/aarch64-unknown-linux-gnu/release/deps/rustcBYeLs4/list" "-Wl,--no-undefined-version" "/build/source/target/aarch64-unknown-linux-gnu/release/deps/rustcBYeLs4/symbols.o" "<2 object files omitted>" "-Wl,--as-needed" "-Wl,-Bstatic" "/build/source/target/aarch64-unknown-linux-gnu/release/deps/{librustls_native_certs-0d620b953ee6f02d,libopenssl_probe-4a169357a1abe055,libonce_cell-6aa0b70a88ffbf5c,librustls-d0328e0923d0d033,libsubtle-0d08b246c4e1d48a,libwebpki-d45122694f4c036b,libaws_lc_rs-7d02b8bd8bd50f91,libuntrusted-6134c02a9f4b320c,libaws_lc_sys-df9764af8fef212a,libring-19af1b333f7b5d70,libgetrandom-398562b6c16685b6,libuntrusted-36105310fd3a5cd9,liblibc-fc3726599e84e7b0,libcfg_if-53f9495ed709ceb6,librustls_pki_types-b847f1eb30e2128c,libzeroize-5d9bfd41b8d33c02,liblog-6e1447ff507ba001,libvalue_bag-a02bcd405e8c1e46,libvalue_bag_serde1-43aba5936f78e536,libserde_fmt-4d92c58242a5b657,libserde-63231ab78953ea7a,liberased_serde-d22c430911855856,libtypeid-aef9917b483161c5,libserde_core-7b7c3380a90e657c}.rlib" "<sysroot>/lib/rustlib/aarch64-unknown-linux-gnu/lib/{libstd-*,libpanic_unwind-*,libobject-*,libmemchr-*,libaddr2line-*,libgimli-*,libcfg_if-*,librustc_demangle-*,libstd_detect-*,libhashbrown-*,librustc_std_workspace_alloc-*,libminiz_oxide-*,libadler2-*,libunwind-*,liblibc-*,librustc_std_workspace_core-*,liballoc-*,libcore-*,libcompiler_builtins-*}.rlib" "-Wl,-Bdynamic" "-lgcc_s" "-lutil" "-lrt" "-lpthread" "-lm" "-ldl" "-lc" "-L" "/build/source/target/aarch64-unknown-linux-gnu/release/deps/rustcBYeLs4/raw-dylibs" "-Wl,--eh-frame-hdr" "-Wl,-z,noexecstack" "-L" "/build/source/target/aarch64-unknown-linux-gnu/release/build/aws-lc-sys-d6d67f78eac93bbe/out" "-L" "/build/source/target/aarch64-unknown-linux-gnu/release/build/ring-aba9844cb074bb24/out" "-L" "<sysroot>/lib/rustlib/aarch64-unknown-linux-gnu/lib" "-o" "/build/source/target/aarch64-unknown-linux-gnu/release/deps/librustls_platform_verifier-25bf85ead65a55d5.so" "-Wl,--gc-sections" "-shared" "-Wl,-z,relro,-z,now" "-Wl,-O1" "-nodefaultlibs" "-fuse-ld=lld"
  = note: some arguments are omitted. use `--verbose` to show all linker arguments
  = note: collect2: fatal error: cannot find 'ld'
          compilation terminated.
          

error: could not compile `rustls-platform-verifier` (lib) due to 1 previous error
```
### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.19.11, NixOS, 26.05 (Yarara), 26.05.20260411.3a9ff42`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.4`
 - nixpkgs: `/nix/store/armjh30n4716z6wvd0dnvl21fa38qcsd-source`

### Notify maintainers

@GaetanLepage
@niklaskorz
@schembriaiden

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/510586
