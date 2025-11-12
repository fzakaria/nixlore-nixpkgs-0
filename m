From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termscp: 0.18.0 -> 0.19.0
Date: Wed, 12 Nov 2025 23:11:09 +0000
Message-ID: <461066.c3524274106@nixpkgs.nixlore.dev>
In-Reply-To: <461066@nixpkgs.nixlore.dev>
References: <461066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461066#issuecomment-3524274106
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461066`
Commit: [`d6f1030ca26d22899f1fb317d2b978293e813033`](https://github.com/NixOS/nixpkgs/commit/d6f1030ca26d22899f1fb317d2b978293e813033) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d6f1030ca26d22899f1fb317d2b978293e813033..pull/461066/head))
Merge: [`a8c2fdfeaa6baf1f8264ef7f93220ea6e79b89f9`](https://github.com/NixOS/nixpkgs/commit/a8c2fdfeaa6baf1f8264ef7f93220ea6e79b89f9)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/19314244637

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461066-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/wwvpx6w7yzbrfyq5qpbzffk9kp1kf2dk-termscp-0.19.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-461066-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/f31z8269661yqr46fqqqfgh4fvjwb0rr-termscp-0.19.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- termscp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- termscp

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- termscp

---

Error logs: `x86_64-darwin`

termscp
<pre>  CFLAGS_x86_64-apple-darwin = None
  cargo:warning=Inherited flag &quot;-fno-omit-frame-pointer&quot; is not supported by the currently used CC
  cargo:warning=Warning: supplying the --target x86_64-apple-macosx != x86_64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/6MCFWZ85AED2/Cocoa-30FV25KD39NTL.pcm&#x27;: &#x27;No such file or directory&#x27;
  cargo:warning=In file included from objc/notify.m:1:
  cargo:warning=objc/notify.h:1:9: fatal error: could not build module &#x27;Cocoa&#x27;
  cargo:warning=    1 | #import &lt;Cocoa/Cocoa.h&gt;
  cargo:warning=      |  ~~~~~~~^
  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/6MCFWZ85AED2/CoreServices-952R3FYBTI6X.pcm&#x27;: &#x27;No such file or directory&#x27;
  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/6MCFWZ85AED2/Foundation-14OSOQUTCNVX7.pcm&#x27;: &#x27;No such file or directory&#x27;
  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/6MCFWZ85AED2/ObjectiveC-101YTV4RIP50P.pcm&#x27;: &#x27;No such file or directory&#x27;
  cargo:warning=5 errors generated.

  --- stderr

  error occurred in cc-rs: command did not execute successfully (status code exit status: 1): env -u IPHONEOS_DEPLOYMENT_TARGET LC_ALL=&quot;C&quot; &quot;/nix/store/byd2xnp55dlbhq1n4kkzhb4amplns3ic-clang-wrapper-21.1.2/bin/cc&quot; &quot;-O3&quot; &quot;-ffunction-sections&quot; &quot;-fdata-sections&quot; &quot;-fPIC&quot; &quot;-m64&quot; &quot;--target=x86_64-apple-macosx&quot; &quot;-mmacosx-version-min=14.0&quot; &quot;-Wall&quot; &quot;-Wextra&quot; &quot;-fmodules&quot; &quot;-Wno-deprecated-declarations&quot; &quot;-mmacos-version-min=14.0&quot; &quot;-o&quot; &quot;/nix/build/nix-9925-2998277652/source/target/x86_64-apple-darwin/release/build/mac-notification-sys-864d9f45594b599c/out/54532c69c7c8f551-notify.o&quot; &quot;-c&quot; &quot;objc/notify.m&quot;

warning: build failed, waiting for other jobs to finish...</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- termscp

---

Error logs: `aarch64-darwin`

termscp
<pre>  CFLAGS_aarch64-apple-darwin = None
  cargo:warning=Inherited flag &quot;-fno-omit-frame-pointer&quot; is not supported by the currently used CC
  cargo:warning=Warning: supplying the --target arm64-apple-macosx != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/2CKLSIJSF8WKK/Cocoa-34KZ8ONUOXIJJ.pcm&#x27;: &#x27;No such file or directory&#x27;
  cargo:warning=In file included from objc/notify.m:1:
  cargo:warning=objc/notify.h:1:9: fatal error: could not build module &#x27;Cocoa&#x27;
  cargo:warning=    1 | #import &lt;Cocoa/Cocoa.h&gt;
  cargo:warning=      |  ~~~~~~~^
  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/2CKLSIJSF8WKK/CoreServices-1YIYPYDANCYPY.pcm&#x27;: &#x27;No such file or directory&#x27;
  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/2CKLSIJSF8WKK/Foundation-2WL54GKFR4P3X.pcm&#x27;: &#x27;No such file or directory&#x27;
  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/2CKLSIJSF8WKK/ObjectiveC-1WXYE085C1U8F.pcm&#x27;: &#x27;No such file or directory&#x27;
  cargo:warning=5 errors generated.

  --- stderr

  error occurred in cc-rs: command did not execute successfully (status code exit status: 1): env -u IPHONEOS_DEPLOYMENT_TARGET LC_ALL=&quot;C&quot; &quot;/nix/store/b0pmskfnq9b3vfqqn2zr0kfp3lj17zaw-clang-wrapper-21.1.2/bin/cc&quot; &quot;-O3&quot; &quot;-ffunction-sections&quot; &quot;-fdata-sections&quot; &quot;-fPIC&quot; &quot;--target=arm64-apple-macosx&quot; &quot;-mmacosx-version-min=14.0&quot; &quot;-Wall&quot; &quot;-Wextra&quot; &quot;-fmodules&quot; &quot;-Wno-deprecated-declarations&quot; &quot;-mmacos-version-min=14.0&quot; &quot;-o&quot; &quot;/nix/build/nix-5953-3522619701/source/target/aarch64-apple-darwin/release/build/mac-notification-sys-18ed88d8cf13f02e/out/54532c69c7c8f551-notify.o&quot; &quot;-c&quot; &quot;objc/notify.m&quot;

warning: build failed, waiting for other jobs to finish...</pre>
