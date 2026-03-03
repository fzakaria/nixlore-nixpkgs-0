From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny-unwrapped: fix cross compile
Date: Tue, 03 Mar 2026 11:22:14 +0000
Message-ID: <496178.c3990361496@nixpkgs.nixlore.dev>
In-Reply-To: <496178@nixpkgs.nixlore.dev>
References: <496178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496178#issuecomment-3990361496
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 496178`
Commit: [`daaf9f2b24be08755ec97e2dafedc2c11ea7f8c4`](https://github.com/NixOS/nixpkgs/commit/daaf9f2b24be08755ec97e2dafedc2c11ea7f8c4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/daaf9f2b24be08755ec97e2dafedc2c11ea7f8c4..pull/496178/head))
Merge: [`04d0514f1c7cf3a2e70a0b8332650a0a5c239651`](https://github.com/NixOS/nixpkgs/commit/04d0514f1c7cf3a2e70a0b8332650a0a5c239651)

Logs: https://github.com/hatch01/nixpkgs-review-gha/actions/runs/22620266365

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cinny (cinny-unwrapped)

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cinny (cinny-unwrapped)

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- cinny-desktop

  :white_check_mark: 1 package built:

- cinny (cinny-unwrapped)

---

Error logs: `x86_64-darwin`

cinny-desktop
<pre>  cargo:warning=      |  ~~~~~~~^

  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/Z4HPS0S3ECIT/CoreServices-2EDOGECCZDRX9.pcm&#x27;: &#x27;No such file or directory&#x27;

  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/Z4HPS0S3ECIT/Foundation-1QJ85I4WU6P6N.pcm&#x27;: &#x27;No such file or directory&#x27;

  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/Z4HPS0S3ECIT/ObjectiveC-3ETXQQJM2EQ8U.pcm&#x27;: &#x27;No such file or directory&#x27;

  cargo:warning=5 errors generated.

  exit status: 1

  --- stderr

  error occurred: Command env -u IPHONEOS_DEPLOYMENT_TARGET &quot;/nix/store/q1843vmrs211i2xb1x16220jq1s3m1nz-clang-wrapper-21.1.8/bin/cc&quot; &quot;-O3&quot; &quot;-ffunction-sections&quot; &quot;-fdata-sections&quot; &quot;-fPIC&quot; &quot;-m64&quot; &quot;-arch&quot; &quot;x86_64&quot; &quot;-Wall&quot; &quot;-Wextra&quot; &quot;-fmodules&quot; &quot;-Wno-deprecated-declarations&quot; &quot;-mmacos-version-min=10.13&quot; &quot;-o&quot; &quot;/nix/build/nix-21555-2909733573/source/src-tauri/target/x86_64-apple-darwin/release/build/mac-notification-sys-0651b234c76f8de1/out/objc/notify.o&quot; &quot;-c&quot; &quot;objc/notify.m&quot; with args &quot;cc&quot; did not execute successfully (status code exit status: 1).

warning: build failed, waiting for other jobs to finish...
       Error failed to build app: failed to build app</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- cinny-desktop

  :white_check_mark: 1 package built:

- cinny (cinny-unwrapped)

---

Error logs: `aarch64-darwin`

cinny-desktop
<pre>  cargo:warning=      |  ~~~~~~~^

  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/236N8UVOQTPLZ/CoreServices-VPWU0XJGCF1C.pcm&#x27;: &#x27;No such file or directory&#x27;

  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/236N8UVOQTPLZ/Foundation-24OA76CSN16SO.pcm&#x27;: &#x27;No such file or directory&#x27;

  cargo:warning=error: unable to open output file &#x27;/homeless-shelter/.cache/clang/ModuleCache/236N8UVOQTPLZ/ObjectiveC-1F5I6GNKAOOB2.pcm&#x27;: &#x27;No such file or directory&#x27;

  cargo:warning=5 errors generated.

  exit status: 1

  --- stderr

  error occurred: Command env -u IPHONEOS_DEPLOYMENT_TARGET &quot;/nix/store/vl936sd1vj8s008akm3gibkgyqk30qhz-clang-wrapper-21.1.8/bin/cc&quot; &quot;-O3&quot; &quot;-ffunction-sections&quot; &quot;-fdata-sections&quot; &quot;-fPIC&quot; &quot;-arch&quot; &quot;arm64&quot; &quot;-Wall&quot; &quot;-Wextra&quot; &quot;-fmodules&quot; &quot;-Wno-deprecated-declarations&quot; &quot;-mmacos-version-min=10.13&quot; &quot;-o&quot; &quot;/nix/build/nix-4092-336955924/source/src-tauri/target/aarch64-apple-darwin/release/build/mac-notification-sys-6164346d374cd490/out/objc/notify.o&quot; &quot;-c&quot; &quot;objc/notify.m&quot; with args &quot;cc&quot; did not execute successfully (status code exit status: 1).

warning: build failed, waiting for other jobs to finish...
       Error failed to build app: failed to build app</pre>
