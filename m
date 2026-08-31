From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.resend: 2.40.1 -> 2.42.0
Date: Mon, 31 Aug 2026 22:47:29 +0000
Message-ID: <558577.c5485809270@nixpkgs.nixlore.dev>
In-Reply-To: <558577@nixpkgs.nixlore.dev>
References: <558577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558577#issuecomment-5485809270
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 558577`
Commit: `5501b6bc3981ff4535d0875f5e2b637b4d6bf28e`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- litellm

  :white_check_mark: 2 packages built:

- python313Packages.resend
- python314Packages.resend

---

litellm
<pre>  cargo:warning=      | ^
  cargo:warning=compilation terminated.
  exit status: 0
  exit status: 0
  exit status: 0
  exit status: 0
  exit status: 0
  exit status: 0
  exit status: 1
  cargo:warning=ToolExecError: command did not execute successfully (status code exit status: 1): LC_ALL=&quot;C&quot; &quot;/nix/store/w88q44gqd1qg5wmkk7v0h97rpiqvam0l-gcc-wrapper-15.3.0/bin/cc&quot; &quot;-O3&quot; &quot;-ffunction-sections&quot; &quot;-fdata-sections&quot; &quot;-fPIC&quot; &quot;-m64&quot; &quot;-std=c11&quot; &quot;-I&quot; &quot;/build/litellm-1.97.0-vendor/source-registry-0/aws-lc-sys-0.43.0/generated-include&quot; &quot;-I&quot; &quot;/build/litellm-1.97.0-vendor/source-registry-0/aws-lc-sys-0.43.0/include&quot; &quot;-I&quot; &quot;/build/litellm-1.97.0-vendor/source-registry-0/aws-lc-sys-0.43.0/aws-lc/include&quot; &quot;-I&quot; &quot;/build/litellm-1.97.0-vendor/source-registry-0/aws-lc-sys-0.43.0/aws-lc/third_party/s2n-bignum/include&quot; &quot;-I&quot; &quot;/build/litellm-1.97.0-vendor/source-registry-0/aws-lc-sys-0.43.0/aws-lc/third_party/s2n-bignum/s2n-bignum-imported/include&quot; &quot;-I&quot; &quot;/build/litellm-1.97.0-vendor/source-registry-0/aws-lc-sys-0.43.0/aws-lc/third_party/jitterentropy/jitterentropy-library&quot; &quot;-I&quot; &quot;/build/litellm-1.97.0-vendor/source-registry-0/aws-lc-sys-0.43.0/aws-lc/third_party/jitterentropy/jitterentropy-library/src&quot; &quot;-Wall&quot; &quot;-Wextra&quot; &quot;-fno-omit-frame-pointer&quot; &quot;-Wno-unused-parameter&quot; &quot;-pthread&quot; &quot;-ffile-prefix-map=/build/litellm-1.97.0-vendor/source-registry-0/aws-lc-sys-0.43.0=&quot; &quot;-D_XOPEN_SOURCE=700&quot; &quot;-DBORINGSSL_IMPLEMENTATION=1&quot; &quot;-DBORINGSSL_PREFIX=aws_lc_0_43_0&quot; &quot;-DAWS_LC_STDALIGN_AVAILABLE=1&quot; &quot;-DAWS_LC_BUILTIN_SWAP_SUPPORTED=1&quot; &quot;-DHAVE_LINUX_RANDOM_H=1&quot; &quot;-o&quot; &quot;/build/source/litellm-rust/target/x86_64-unknown-linux-gnu/release/build/aws-lc-sys-907f608395a2d1a8/out/f8e4fd781484bd36-bcm.o&quot; &quot;-c&quot; &quot;/build/litellm-1.97.0-vendor/source-registry-0/aws-lc-sys-0.43.0/aws-lc/crypto/fipsmodule/bcm.c&quot;

  --- stderr

  error occurred in cc-rs: command did not execute successfully (status code exit status: 1): LC_ALL=&quot;C&quot; &quot;/nix/store/w88q44gqd1qg5wmkk7v0h97rpiqvam0l-gcc-wrapper-15.3.0/bin/cc&quot; &quot;-O3&quot; &quot;-ffunction-sections&quot; &quot;-fdata-sections&quot; &quot;-fPIC&quot; &quot;-m64&quot; &quot;-std=c11&quot; &quot;-I&quot; &quot;/build/litellm-1.97.0-vendor/source-registry-0/aws-lc-sys-0.43.0/generated-include&quot; &quot;-I&quot; &quot;/build/litellm-1.97.0-vendor/source-registry-0/aws-lc-sys-0.43.0/include&quot; &quot;-I&quot; &quot;/build/litellm-1.97.0-vendor/source-registry-0/aws-lc-sys-0.43.0/aws-lc/include&quot; &quot;-I&quot; &quot;/build/litellm-1.97.0-vendor/source-registry-0/aws-lc-sys-0.43.0/aws-lc/third_party/s2n-bignum/include&quot; &quot;-I&quot; &quot;/build/litellm-1.97.0-vendor/source-registry-0/aws-lc-sys-0.43.0/aws-lc/third_party/s2n-bignum/s2n-bignum-imported/include&quot; &quot;-I&quot; &quot;/build/litellm-1.97.0-vendor/source-registry-0/aws-lc-sys-0.43.0/aws-lc/third_party/jitterentropy/jitterentropy-library&quot; &quot;-I&quot; &quot;/build/litellm-1.97.0-vendor/source-registry-0/aws-lc-sys-0.43.0/aws-lc/third_party/jitterentropy/jitterentropy-library/src&quot; &quot;-Wall&quot; &quot;-Wextra&quot; &quot;-fno-omit-frame-pointer&quot; &quot;-Wno-unused-parameter&quot; &quot;-pthread&quot; &quot;-ffile-prefix-map=/build/litellm-1.97.0-vendor/source-registry-0/aws-lc-sys-0.43.0=&quot; &quot;-D_XOPEN_SOURCE=700&quot; &quot;-DBORINGSSL_IMPLEMENTATION=1&quot; &quot;-DBORINGSSL_PREFIX=aws_lc_0_43_0&quot; &quot;-DAWS_LC_STDALIGN_AVAILABLE=1&quot; &quot;-DAWS_LC_BUILTIN_SWAP_SUPPORTED=1&quot; &quot;-DHAVE_LINUX_RANDOM_H=1&quot; &quot;-o&quot; &quot;/build/source/litellm-rust/target/x86_64-unknown-linux-gnu/release/build/aws-lc-sys-907f608395a2d1a8/out/f8e4fd781484bd36-bcm.o&quot; &quot;-c&quot; &quot;/build/litellm-1.97.0-vendor/source-registry-0/aws-lc-sys-0.43.0/aws-lc/crypto/fipsmodule/bcm.c&quot;

💥 maturin failed
  Caused by: Failed to build a native library through cargo
  Caused by: Cargo build finished with &quot;exit status: 101&quot;: `env -u CARGO PYO3_BUILD_EXTENSION_MODULE=&quot;1&quot; PYO3_ENVIRONMENT_SIGNATURE=&quot;cpython-3.14-64bit&quot; PYO3_PYTHON=&quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/bin/python3.14&quot; PYTHON_SYS_EXECUTABLE=&quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/bin/python3.14&quot; &quot;cargo&quot; &quot;rustc&quot; &quot;--jobs&quot; &quot;24&quot; &quot;--profile&quot; &quot;release&quot; &quot;--target&quot; &quot;x86_64-unknown-linux-gnu&quot; &quot;--message-format&quot; &quot;json-render-diagnostics&quot; &quot;--offline&quot; &quot;--manifest-path&quot; &quot;/build/source/litellm-rust/crates/python-bridge/Cargo.toml&quot; &quot;--lib&quot; &quot;--&quot; &quot;-C&quot; &quot;strip=symbols&quot;`</pre>
